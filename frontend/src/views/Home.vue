<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import { NCard, NStatistic, NSpace, NButton, NInputNumber, NModal, NForm, NFormItem, NSpin } from 'naive-ui'
import { useMessage } from 'naive-ui'
import * as echarts from 'echarts'
import request from '../utils/request'

const message = useMessage()

interface UserInfo {
  id: number
  username: string
  totalBalance: number
  maxHealthPoints: number
  maxDefenseValue: number
  createdAt: string
  updatedAt: string
}

interface Record {
  id: number
  userId: number
  date: string
  balanceChange: number
  createdAt: string
}

const userInfo = ref<UserInfo | null>(null)
const records = ref<Record[]>([])
const loading = ref(false)
const chartRef = ref<HTMLDivElement>()
let chartInstance: echarts.ECharts | null = null

const showModal = ref(false)
const updating = ref(false)
const editForm = ref({
  maxHealthPoints: 100,
  maxDefenseValue: 10
})

const openEditModal = () => {
  if (userInfo.value) {
    editForm.value.maxHealthPoints = userInfo.value.maxHealthPoints
    editForm.value.maxDefenseValue = userInfo.value.maxDefenseValue
  }
  showModal.value = true
}

const handleUpdate = async () => {
  updating.value = true
  try {
    await request.put('/user/update', editForm.value)
    message.success('更新成功')
    showModal.value = false
    await fetchUserInfo()
  } catch (error) {
    message.error('更新失败')
  } finally {
    updating.value = false
  }
}

const fetchUserInfo = async () => {
  loading.value = true
  try {
    const response = await request.get('/user/info')
    userInfo.value = response
  } catch (error) {
    console.error('获取用户信息失败:', error)
    message.error('获取用户信息失败')
  } finally {
    loading.value = false
  }
}

const fetchRecords = async () => {
  try {
    const response = await request.get('/record/list')
    records.value = response
  } catch (error) {
    console.error('获取记录失败:', error)
    message.error('获取记录失败')
  }
}

const initChart = () => {
  if (!chartRef.value) return

  chartInstance = echarts.init(chartRef.value)

  // 1. 先对记录按日期升序排序（旧 -> 新）
  const sortedRecords = [...records.value].sort((a, b) =>
      new Date(a.date).getTime() - new Date(b.date).getTime()
  )

  const dates = sortedRecords.map(r => r.date)

  // 如果你的 record 里直接存储的是当前余额（而不是变化量），则改为：
  const balances = sortedRecords.map(r => r.balanceChange)

  const option = {
    title: {
      text: '金币变化趋势',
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
      name: '金币数量'
    },
    series: [
      {
        name: '金币',
        type: 'line',
        data: balances,
        smooth: true,
        areaStyle: {
          opacity: 0.3
        },
        itemStyle: {
          color: '#18a058'
        }
      }
    ]
  }

  chartInstance.setOption(option)
}

const handleResize = () => {
  chartInstance?.resize()
}

onMounted(async () => {
  await fetchUserInfo()
  await fetchRecords()

  if (records.value.length > 0) {
    initChart()
    window.addEventListener('resize', handleResize)
  }
})

onUnmounted(() => {
  chartInstance?.dispose()
  window.removeEventListener('resize', handleResize)
})
</script>

<template>
  <div style="max-width: 800px; margin: 0 auto">
    <NCard title="首页" :bordered="false">
      <NSpace vertical size="large">
        <div v-if="loading">
          <p>加载中...</p>
        </div>
        <template v-else-if="userInfo">
          <NCard :bordered="false" style="background: #f5f5f5">
            <NSpace justify="space-between" align="center">
              <NStatistic label="当前总金币" :value="userInfo.totalBalance">
                <template #prefix><span style="font-size: 20px">🪙</span></template>
              </NStatistic>
              <NStatistic label="生命值" :value="userInfo.maxHealthPoints">
                <template #prefix><span style="font-size: 20px">❤️</span></template>
              </NStatistic>
              <NStatistic label="防御值" :value="userInfo.maxDefenseValue">
                <template #prefix><span style="font-size: 20px">🛡️</span></template>
              </NStatistic>
              <NButton size="small" @click="openEditModal">编辑</NButton>
            </NSpace>
          </NCard>
        </template>
        <div v-else>
          <p>还没有设置初始金币，请前往记账页面进行首次记账</p>
        </div>
        <NCard v-if="records.length > 0" :bordered="false" style="background: #f5f5f5">
          <div ref="chartRef" style="width: 100%; height: 400px"></div>
        </NCard>
      </NSpace>
    </NCard>

    <NModal v-model:show="showModal" preset="card" title="编辑属性" style="width: 400px">
      <NSpin :show="updating">
        <NForm :model="editForm" label-placement="left" label-width="80">
          <NFormItem label="❤️ 生命值">
            <NInputNumber v-model:value="editForm.maxHealthPoints" :min="1" style="width: 100%" />
          </NFormItem>
          <NFormItem label="🛡️ 防御值">
            <NInputNumber v-model:value="editForm.maxDefenseValue" :min="0" style="width: 100%" />
          </NFormItem>
        </NForm>
      </NSpin>
      <template #footer>
        <NSpace justify="end">
          <NButton @click="showModal = false">取消</NButton>
          <NButton type="primary" @click="handleUpdate" :loading="updating">保存</NButton>
        </NSpace>
      </template>
    </NModal>
  </div>
</template>

<style scoped>
</style>
