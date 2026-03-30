<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted, nextTick } from 'vue'
import { NCard, NButton, NSpace, NForm, NFormItem, NInput, NDatePicker, NPopconfirm, NGrid, NGi, NStatistic, NSpin, NTabs, NTabPane, NTag, NSelect, NDataTable } from 'naive-ui'
import { useMessage } from 'naive-ui'
import * as echarts from 'echarts'
import request from '../utils/request'

const message = useMessage()

interface Quest {
  id: number
  date: string
  questName: string
  characterName: string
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

const quests = ref<Quest[]>([])
const dailyStats = ref<DailyStat[]>([])
const charRanking = ref<CharRank[]>([])
const loading = ref(false)
const saving = ref(false)
const chartRef = ref<HTMLDivElement>()
let chartInstance: echarts.ECharts | null = null

const filterCharacterName = ref('')
const filterDate = ref<number | null>(null)

const questNameOptions = [
  { label: '寒月木', value: '寒月木' },
  { label: '夕阳花', value: '夕阳花' },
  { label: '火龙草', value: '火龙草' },
  { label: '冰龙草', value: '冰龙草' },
  { label: '深海珊瑚', value: '深海珊瑚' }
]

const form = ref({
  date: Date.now(),
  questName: '寒月木',
  characterName: '',
  accountRemark: ''
})

const groupedByDate = computed(() => {
  const map = new Map<string, Quest[]>()
  quests.value.forEach(q => {
    if (!map.has(q.date)) map.set(q.date, [])
    map.get(q.date)!.push(q)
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
  { title: '出现次数', key: 'count', width: 120 }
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

    const [questsRes, statsRes, rankRes] = await Promise.all([
      request.get('/legendary/list', { params }),
      request.get('/legendary/daily-stats'),
      request.get('/legendary/character-ranking')
    ])
    quests.value = questsRes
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
  if (!form.value.questName.trim()) {
    message.warning('请输入任务名称')
    return
  }
  if (!form.value.characterName.trim()) {
    message.warning('请输入角色名')
    return
  }
  saving.value = true
  try {
    const date = new Date(form.value.date)
    const dateStr = `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
    await request.post('/legendary/create', {
      date: dateStr,
      questName: form.value.questName,
      characterName: form.value.characterName,
      accountRemark: form.value.accountRemark || null
    })
    message.success('添加成功')
    form.value.characterName = ''
    form.value.accountRemark = ''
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
    await request.delete(`/legendary/delete/${id}`)
    message.success('删除成功')
    await fetchAll()
    updateChart()
  } catch (error) {
    message.error('删除失败')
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
      text: '每日传说任务数量趋势',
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
      name: '数量',
      minInterval: 1
    },
    series: [
      {
        name: '传说任务',
        type: 'line',
        data: counts,
        smooth: true,
        areaStyle: { opacity: 0.3 },
        itemStyle: { color: '#f0a020' }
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
    <NCard title="传说任务统计" :bordered="false">
      <NSpace vertical size="large">
        <NCard title="快速录入" :bordered="false" style="background: #f5f5f5">
          <NForm :model="form" label-placement="left" label-width="80" inline>
            <NFormItem label="日期">
              <NDatePicker v-model:value="form.date" type="date" style="width: 180px" />
            </NFormItem>
            <NFormItem label="任务名称">
              <NSelect v-model:value="form.questName" :options="questNameOptions" placeholder="请选择" style="width: 160px" />
            </NFormItem>
            <NFormItem label="角色名">
              <NInput v-model:value="form.characterName" placeholder="如：亚瑟" style="width: 140px" />
            </NFormItem>
            <NFormItem label="任务备注">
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
            <NStatistic label="总传说任务数">
              <template #prefix><span>📜</span></template>
              {{ quests.length }}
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
                      <NTag size="small" round>{{ group.items.length }} 条</NTag>
                    </NSpace>
                  </template>
                  <div v-for="item in group.items" :key="item.id"
                    style="display: flex; align-items: center; justify-content: space-between; padding: 6px 0; border-bottom: 1px solid #eee"
                  >
                    <NSpace align="center" size="large">
                      <NTag type="warning" size="small">{{ item.questName }}</NTag>
                      <span style="font-weight: 500">{{ item.characterName }}</span>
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
