<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted, nextTick, h } from 'vue'
import { NCard, NButton, NSpace, NForm, NFormItem, NInput, NDatePicker, NPopconfirm, NGrid, NGi, NStatistic, NSpin, NTabs, NTabPane, NInputNumber, NDataTable, NTag, NAlert, NSteps, NStep } from 'naive-ui'
import { useMessage } from 'naive-ui'
import * as echarts from 'echarts'
import request from '../utils/request'

const message = useMessage()

interface PetHeartRecord {
  id: number
  date: string
  characterName: string
  count: number
  accountRemark: string
  createdAt: string
}

interface DailyStat {
  date: string
  count: number
}

interface CharRank {
  characterName: string
  count: number
}

interface AiParsedItem {
  character_name: string
  count: number
  account_remark?: string
}

const records = ref<PetHeartRecord[]>([])
const dailyStats = ref<DailyStat[]>([])
const charRanking = ref<CharRank[]>([])
const loading = ref(false)
const saving = ref(false)
const chartRef = ref<HTMLDivElement>()
let chartInstance: echarts.ECharts | null = null

const filterCharacterName = ref('')
const filterDate = ref<number | null>(null)

const form = ref({
  date: Date.now(),
  characterName: '',
  count: 1,
  accountRemark: '牛之心'
})

const aiMessage = ref('')
const aiParsing = ref(false)
const aiParsedList = ref<AiParsedItem[]>([])
const aiBatchSaving = ref(false)
const aiStep = ref(1)

const groupedByDate = computed(() => {
  const map = new Map<string, PetHeartRecord[]>()
  records.value.forEach(r => {
    if (!map.has(r.date)) map.set(r.date, [])
    map.get(r.date)!.push(r)
  })
  return Array.from(map.entries())
    .sort((a, b) => b[0].localeCompare(a[0]))
    .map(([date, items]) => ({ date, items }))
})

const formatDisplayDate = (dateStr: string) => {
  const parts = dateStr.split('-')
  return `${parseInt(parts[1])}月${parseInt(parts[2])}日`
}

const charColumns = [
  { title: '排名', key: 'rank', width: 80, render: (_: any, index: number) => index + 1 },
  { title: '角色名', key: 'characterName' },
  { title: '获得总次数', key: 'count', width: 120 }
]

const formatDateParam = (ts: number | null): string => {
  if (!ts) return ''
  const d = new Date(ts)
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`
}

const fetchAll = async () => {
  loading.value = true
  try {
    const params: Record<string, string> = {}
    if (filterCharacterName.value) params.characterName = filterCharacterName.value
    if (filterDate.value) params.date = formatDateParam(filterDate.value)

    const [recordsRes, statsRes, rankRes] = await Promise.all([
      request.get('/pet-heart/list', { params }),
      request.get('/pet-heart/daily-stats'),
      request.get('/pet-heart/character-ranking')
    ])
    records.value = recordsRes
    dailyStats.value = statsRes
    charRanking.value = rankRes
  } catch (error) {
    message.error('获取数据失败')
  } finally {
    loading.value = false
  }
}

const handleSearch = () => {
  fetchAll()
}

const handleResetFilter = () => {
  filterCharacterName.value = ''
  filterDate.value = null
  fetchAll()
}

const handleAdd = async () => {
  if (!form.value.characterName.trim()) {
    message.warning('请输入角色名')
    return
  }
  saving.value = true
  try {
    const dateStr = formatDateParam(form.value.date)
    await request.post('/pet-heart/create', {
      date: dateStr,
      characterName: form.value.characterName,
      count: form.value.count,
      accountRemark: form.value.accountRemark || null
    })
    message.success('添加成功')
    form.value.characterName = ''
    form.value.count = 1
    await fetchAll()
    updateChart()
  } catch (error) {
    message.error('添加失败')
  } finally {
    saving.value = false
  }
}

const handleDelete = async (id: number) => {
  try {
    await request.delete(`/pet-heart/delete/${id}`)
    message.success('删除成功')
    await fetchAll()
    updateChart()
  } catch (error) {
    message.error('删除失败')
  }
}

const handleAiParse = async () => {
  if (!aiMessage.value.trim()) {
    message.warning('请输入宠物之心获取描述')
    return
  }
  aiParsing.value = true
  try {
    const res = await request.post('/pet-heart/ai/batch/generate', { message: aiMessage.value.trim() })
    aiParsedList.value = (res as AiParsedItem[]).map(item => ({
      character_name: item.character_name || '',
      count: item.count || 1,
      account_remark: item.account_remark || ''
    }))
    aiStep.value = 2
    message.success('AI 解析完成，请确认或修改后保存')
  } catch (error) {
    message.error('AI 解析失败，请重试')
  } finally {
    aiParsing.value = false
  }
}

const handleAiBack = () => {
  aiStep.value = 1
  aiParsedList.value = []
}

const handleAiRemoveItem = (index: number) => {
  aiParsedList.value.splice(index, 1)
}

const handleAiAddItem = () => {
  aiParsedList.value.push({
    character_name: '',
    count: 1,
    account_remark: ''
  })
}

const handleAiBatchSave = async () => {
  const validItems = aiParsedList.value.filter(item => item.character_name.trim())
  if (validItems.length === 0) {
    message.warning('至少需要一条有效记录')
    return
  }
  aiBatchSaving.value = true
  try {
    const dateStr = formatDateParam(form.value.date)
    const dtoList = validItems.map(item => ({
      date: dateStr,
      characterName: item.character_name.trim(),
      count: item.count || 1,
      accountRemark: item.account_remark?.trim() || null
    }))
    await request.post('/pet-heart/batch/add', dtoList)
    message.success('批量添加成功')
    aiStep.value = 1
    aiMessage.value = ''
    aiParsedList.value = []
    await fetchAll()
    updateChart()
  } catch (error) {
    message.error('批量添加失败')
  } finally {
    aiBatchSaving.value = false
  }
}

const initChart = () => {
  if (!chartRef.value) return
  if (chartInstance) {
    chartInstance.dispose()
  }
  chartInstance = echarts.init(chartRef.value)

  const dates = dailyStats.value.map(s => s.date)
  const counts = dailyStats.value.map(s => s.count)

  const option = {
    title: {
      text: '每日宠物之心获得趋势',
      left: 'center'
    },
    tooltip: {
      trigger: 'axis'
    },
    xAxis: {
      type: 'category',
      data: dates,
      name: '日期'
    },
    yAxis: {
      type: 'value',
      name: '次数',
      minInterval: 1
    },
    series: [
      {
        name: '宠物之心',
        type: 'line',
        data: counts,
        smooth: true,
        areaStyle: { opacity: 0.3 },
        itemStyle: { color: '#e06090' }
      }
    ]
  }

  chartInstance.setOption(option)
}

// 更新图表的核心方法
const updateChart = () => {
  if (!chartInstance) return
  if (!dailyStats.value.length) {
    // 如果没有数据，可清空图表或显示空状态
    chartInstance.clear()
    return
  }

  const dates = dailyStats.value.map(s => s.date)
  const counts = dailyStats.value.map(s => s.count)

  // 只更新 series 数据，保留其他配置（如标题、坐标轴样式）
  chartInstance.setOption({
    xAxis: { data: dates },
    series: [{ data: counts }]
  })
}

const handleResize = () => {
  chartInstance?.resize()
}

onMounted(async () => {
  await fetchAll()
  await nextTick()
  if (dailyStats.value.length > 0) {
    initChart()
  }
  window.addEventListener('resize', handleResize)
})

onUnmounted(() => {
  chartInstance?.dispose()
  window.removeEventListener('resize', handleResize)
})
</script>

<template>
  <div style="max-width: 1000px; margin: 0 auto">
    <NCard title="宠物之心记录" :bordered="false">
      <NSpace vertical size="large">
        <NCard title="AI 智能录入" :bordered="false" style="background: linear-gradient(135deg, #f0f5ff 0%, #f5f0ff 100%)">
          <NSteps :current="aiStep" style="margin-bottom: 20px">
            <NStep title="输入描述" description="用自然语言描述获取情况" />
            <NStep title="确认并保存" description="检查并修改解析结果" />
          </NSteps>

          <template v-if="aiStep === 1">
            <NForm label-placement="left" label-width="80">
              <NFormItem label="日期">
                <NDatePicker v-model:value="form.date" type="date" style="width: 180px" />
              </NFormItem>
              <NFormItem label="描述">
                <NInput
                  v-model:value="aiMessage"
                  type="textarea"
                  placeholder="用自然语言描述宠物之心的获取情况，例如：终有结果获得了牛之心，迷路的小鹿获得了2个水豚之心"
                  :autosize="{ minRows: 2, maxRows: 5 }"
                />
              </NFormItem>
              <NFormItem>
                <NButton type="primary" @click="handleAiParse" :loading="aiParsing">
                  AI 解析
                </NButton>
              </NFormItem>
            </NForm>
          </template>

          <template v-else>
            <NAlert type="info" title="AI 解析结果" style="margin-bottom: 12px">
              以下为 AI 解析出的记录，你可以直接修改角色名、次数和备注，确认无误后点击批量保存。
            </NAlert>
            <div v-for="(item, index) in aiParsedList" :key="index"
              style="display: flex; align-items: center; gap: 8px; margin-bottom: 8px; padding: 8px; background: #fff; border-radius: 6px; border: 1px solid #e8e8e8"
            >
              <span style="color: #999; font-size: 12px; min-width: 24px">{{ index + 1 }}</span>
              <NInput v-model:value="item.character_name" placeholder="角色名" style="width: 140px" size="small" />
              <NInputNumber v-model:value="item.count" :min="1" placeholder="次数" style="width: 90px" size="small" />
              <NInput v-model:value="item.account_remark" placeholder="备注(如牛之心)" style="width: 130px" size="small" />
              <NButton size="tiny" type="error" quaternary @click="handleAiRemoveItem(index)">删除</NButton>
            </div>
            <NSpace style="margin-top: 12px">
              <NButton size="small" @click="handleAiAddItem">+ 添加一条</NButton>
            </NSpace>
            <NSpace style="margin-top: 16px" justify="end">
              <NButton @click="handleAiBack">上一步</NButton>
              <NButton type="primary" @click="handleAiBatchSave" :loading="aiBatchSaving">
                批量保存 ({{ aiParsedList.filter(i => i.character_name.trim()).length }} 条)
              </NButton>
            </NSpace>
          </template>
        </NCard>

        <NCard title="快速录入" :bordered="false" style="background: #f5f5f5">
          <NForm :model="form" label-placement="left" label-width="80" inline>
            <NFormItem label="日期">
              <NDatePicker v-model:value="form.date" type="date" style="width: 180px" />
            </NFormItem>
            <NFormItem label="角色名">
              <NInput v-model:value="form.characterName" placeholder="如：亚瑟" style="width: 140px" />
            </NFormItem>
            <NFormItem label="次数">
              <NInputNumber v-model:value="form.count" :min="1" style="width: 100px" />
            </NFormItem>
            <NFormItem label="账号备注">
              <NInput v-model:value="form.accountRemark" placeholder="如：大号" style="width: 120px" />
            </NFormItem>
            <NFormItem>
              <NButton type="primary" @click="handleAdd" :loading="saving">添加</NButton>
            </NFormItem>
          </NForm>
        </NCard>

        <NCard title="筛选" :bordered="false" style="background: #f5f5f5">
          <NForm inline label-placement="left" label-width="80">
            <NFormItem label="角色名">
              <NInput v-model:value="filterCharacterName" placeholder="模糊搜索" style="width: 140px" clearable />
            </NFormItem>
            <NFormItem label="日期">
              <NDatePicker v-model:value="filterDate" type="date" clearable style="width: 180px" />
            </NFormItem>
            <NFormItem>
              <NButton type="primary" @click="handleSearch">搜索</NButton>
              <NButton style="margin-left: 8px" @click="handleResetFilter">重置</NButton>
            </NFormItem>
          </NForm>
        </NCard>

        <NGrid :cols="3" :x-gap="16">
          <NGi>
            <NStatistic label="总获得次数">
              <template #prefix><span>💗</span></template>
              {{ records.reduce((sum, r) => sum + r.count, 0) }}
            </NStatistic>
          </NGi>
          <NGi>
            <NStatistic label="不同角色数">
              <template #prefix><span>👥</span></template>
              {{ charRanking.length }}
            </NStatistic>
          </NGi>
          <NGi>
            <NStatistic label="记录天数">
              <template #prefix><span>📅</span></template>
              {{ dailyStats.length }}
            </NStatistic>
          </NGi>
        </NGrid>

        <NCard v-if="dailyStats.length > 0" :bordered="false" style="background: #f5f5f5">
          <div ref="chartRef" style="width: 100%; height: 350px"></div>
        </NCard>

        <NTabs type="line" animated>
          <NTabPane name="records" tab="全部记录">
            <NSpin :show="loading">
              <NSpace vertical size="large" v-if="groupedByDate.length > 0">
                <NCard
                  v-for="group in groupedByDate"
                  :key="group.date"
                  :bordered="false"
                  style="background: #fafafa"
                >
                  <template #header>
                    <NSpace align="center">
                      <span style="font-weight: bold; font-size: 16px">{{ formatDisplayDate(group.date) }}</span>
                      <NTag size="small" round>{{ group.items.reduce((sum, r) => sum + r.count, 0) }} 次</NTag>
                    </NSpace>
                  </template>
                  <div v-for="item in group.items" :key="item.id"
                    style="display: flex; align-items: center; justify-content: space-between; padding: 6px 0; border-bottom: 1px solid #eee"
                  >
                    <NSpace align="center" size="large">
                      <span style="font-weight: 500">{{ item.characterName }}</span>
                      <NTag type="success" size="small">x{{ item.count }}</NTag>
                      <span v-if="item.accountRemark" style="color: #999; font-size: 13px">{{ item.accountRemark }}</span>
                    </NSpace>
                    <NPopconfirm @positive-click="handleDelete(item.id)">
                      <template #trigger>
                        <NButton size="tiny" type="error" quaternary>删除</NButton>
                      </template>
                      确定删除？
                    </NPopconfirm>
                  </div>
                </NCard>
              </NSpace>
              <div v-else style="text-align: center; color: #999; padding: 20px">暂无记录</div>
            </NSpin>
          </NTabPane>
          <NTabPane name="ranking" tab="角色排行榜">
            <NDataTable
              :columns="charColumns"
              :data="charRanking"
              :bordered="false"
              size="small"
              :pagination="false"
            />
          </NTabPane>
        </NTabs>
      </NSpace>
    </NCard>
  </div>
</template>

<style scoped>
</style>
