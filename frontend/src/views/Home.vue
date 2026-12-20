<script setup lang="ts">
import { ref, onMounted, onUnmounted, nextTick } from 'vue'
import { useMessage, NModal, NSpin } from 'naive-ui'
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

const showIncomeModal = ref(false)
const incomeStats = ref({
  weekIncome: 0,
  monthIncome: 0,
  weekBestDay: '',
  weekBestAmount: 0,
  monthBestDay: '',
  monthBestAmount: 0
})

const computeIncomeStats = () => {
  const now = new Date()
  const today = now.getDay() // 0=Sun, 1=Mon, ..., 6=Sat

  // This week's Monday
  const monday = new Date(now)
  const diff = today === 0 ? 6 : today - 1
  monday.setDate(now.getDate() - diff)
  monday.setHours(0, 0, 0, 0)

  // This month's first day
  const monthStart = new Date(now.getFullYear(), now.getMonth(), 1)

  let weekIncome = 0
  let monthIncome = 0
  let weekBest: Record | null = null
  let monthBest: Record | null = null

  for (const r of records.value) {
    const d = new Date(r.date)

    if (d >= monday && d <= now && r.balanceChange > 0) {
      weekIncome += r.balanceChange
      if (!weekBest || r.balanceChange > weekBest.balanceChange) {
        weekBest = r
      }
    }

    if (d >= monthStart && d <= now && r.balanceChange > 0) {
      monthIncome += r.balanceChange
      if (!monthBest || r.balanceChange > monthBest.balanceChange) {
        monthBest = r
      }
    }
  }

  incomeStats.value = {
    weekIncome,
    monthIncome,
    weekBestDay: weekBest ? weekBest.date : '',
    weekBestAmount: weekBest ? weekBest.balanceChange : 0,
    monthBestDay: monthBest ? monthBest.date : '',
    monthBestAmount: monthBest ? monthBest.balanceChange : 0
  }

  showIncomeModal.value = true
}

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
  }
}

function hexToRgba(hex: string, alpha: number): string {
  const r = parseInt(hex.slice(1, 3), 16)
  const g = parseInt(hex.slice(3, 5), 16)
  const b = parseInt(hex.slice(5, 7), 16)
  return `rgba(${r}, ${g}, ${b}, ${alpha})`
}

const initChart = () => {
  if (!chartRef.value || records.value.length === 0) return

  // Read CSS variables for current theme
  const style = getComputedStyle(document.documentElement)
  const bgCard = style.getPropertyValue('--bg-card').trim() || '#151b35'
  const textPrimary = style.getPropertyValue('--text-primary').trim() || '#e8e0d0'
  const textMuted = style.getPropertyValue('--text-muted').trim() || '#5a5550'
  const gold = style.getPropertyValue('--gold').trim() || '#c9a84c'
  const borderGold = style.getPropertyValue('--border-gold-dim').trim() || 'rgba(201, 168, 76, 0.3)'
  const borderSubtle = style.getPropertyValue('--border-subtle').trim() || 'rgba(255,255,255,0.04)'

  chartInstance = echarts.init(chartRef.value)

  const sortedRecords = [...records.value].sort((a, b) =>
    new Date(a.date).getTime() - new Date(b.date).getTime()
  )

  const dates = sortedRecords.map(r => r.date)
  const balances = sortedRecords.map(r => r.balanceChange)

  chartInstance.setOption({
    grid: { left: 50, right: 20, top: 20, bottom: 30 },
    tooltip: {
      trigger: 'axis',
      backgroundColor: bgCard,
      borderColor: borderGold,
      textStyle: { color: textPrimary, fontSize: 12 }
    },
    xAxis: {
      type: 'category',
      data: dates,
      axisLine: { lineStyle: { color: borderGold } },
      axisLabel: { color: textMuted, fontSize: 11 },
      splitLine: { show: false }
    },
    yAxis: {
      type: 'value',
      name: '金币',
      nameTextStyle: { color: textMuted, fontSize: 11, fontFamily: 'Cinzel, serif' },
      axisLine: { show: false },
      axisLabel: { color: textMuted, fontSize: 11 },
      splitLine: { lineStyle: { color: borderSubtle, type: 'dashed' } }
    },
    series: [{
      name: '金币',
      type: 'line',
      data: balances,
      smooth: true,
      symbol: 'circle',
      symbolSize: 6,
      lineStyle: { color: gold, width: 2 },
      itemStyle: { color: gold },
      areaStyle: {
        color: {
          type: 'linear', x: 0, y: 0, x2: 0, y2: 1,
          colorStops: [
            { offset: 0, color: hexToRgba(gold, 0.25) },
            { offset: 1, color: hexToRgba(gold, 0.02) }
          ]
        }
      }
    }]
  })
}

const handleResize = () => {
  chartInstance?.resize()
}

let themeObserver: MutationObserver | null = null

onMounted(async () => {
  await fetchUserInfo()
  await fetchRecords()
  await nextTick()
  if (records.value.length > 0) {
    initChart()
    window.addEventListener('resize', handleResize)
    // Re-render chart on theme switch
    themeObserver = new MutationObserver(() => {
      if (chartInstance) {
        chartInstance.dispose()
        chartInstance = null
        initChart()
      }
    })
    themeObserver.observe(document.documentElement, { attributes: true, attributeFilter: ['data-theme'] })
  }
})

onUnmounted(() => {
  chartInstance?.dispose()
  window.removeEventListener('resize', handleResize)
  themeObserver?.disconnect()
})
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">◈</div>
        <div>
          <div class="magic-page-header__title">首 页</div>
          <div class="magic-page-header__subtitle">冒险者的财务总览</div>
        </div>
      </div>
      <div class="magic-page-header__right">
        <button class="magic-btn magic-btn--small" @click="computeIncomeStats">◈ 收入统计</button>
      </div>
    </div>

    <!-- Stats row -->
    <div v-if="loading" class="magic-empty">
      <div class="magic-empty__icon">◈</div>
      <div class="magic-empty__text">正在加载手札数据...</div>
    </div>

    <template v-else-if="userInfo">
      <div class="magic-stats">
        <div class="magic-stat magic-stat--gold">
          <div class="magic-stat__icon">✦</div>
          <div class="magic-stat__value">{{ userInfo.totalBalance.toLocaleString() }}</div>
          <div class="magic-stat__label">当前总金币</div>
        </div>
        <div class="magic-stat">
          <div class="magic-stat__icon">♥</div>
          <div class="magic-stat__value">{{ userInfo.maxHealthPoints }}</div>
          <div class="magic-stat__label">生命值</div>
        </div>
        <div class="magic-stat">
          <div class="magic-stat__icon">◈</div>
          <div class="magic-stat__value">{{ userInfo.maxDefenseValue }}</div>
          <div class="magic-stat__label">防御值</div>
        </div>
      </div>

      <div style="margin-top: 8px; text-align: right">
        <button class="magic-btn magic-btn--small" @click="openEditModal">编辑属性</button>
      </div>

      <!-- Chart -->
      <div class="magic-card" style="margin-top: 20px" v-if="records.length > 0">
        <div class="magic-card__header">
          <div class="magic-card__title">金币变化趋势</div>
        </div>
        <div ref="chartRef" style="width: 100%; height: 360px"></div>
      </div>

      <div v-else class="magic-card" style="margin-top: 20px; text-align: center; padding: 48px">
        <div class="magic-empty__icon" style="font-size: 2rem">◎</div>
        <div class="magic-empty__text" style="margin-top: 12px">
          还没有金币记录<br/>
          <span style="color: var(--text-muted); font-size: 0.85rem">前往「记账」页面开始记录你的第一笔财富吧</span>
        </div>
      </div>
    </template>
  </div>

  <!-- Edit Modal -->
  <NModal v-model:show="showModal" preset="card" title="✨ 编辑属性" style="max-width: 420px; width: 90vw">
    <NSpin :show="updating">
      <div style="display: flex; flex-direction: column; gap: 16px">
        <div>
          <label class="modal-field-label">♥ 生命值</label>
          <n-input-number v-model:value="editForm.maxHealthPoints" :min="1" style="width: 100%" />
        </div>
        <div>
          <label class="modal-field-label">◈ 防御值</label>
          <n-input-number v-model:value="editForm.maxDefenseValue" :min="0" style="width: 100%" />
        </div>
      </div>
    </NSpin>
    <template #footer>
      <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
        <button class="magic-btn magic-btn--small" @click="showModal = false">取消</button>
        <button class="magic-btn magic-btn--primary magic-btn--small" @click="handleUpdate" :disabled="updating">保存</button>
      </div>
    </template>
  </NModal>

  <!-- Income Stats Modal -->
  <NModal v-model:show="showIncomeModal" preset="card" title="◈ 收入统计" style="max-width: 480px; width: 90vw">
    <div class="income-stats">
      <div class="income-section">
        <div class="income-section__title">本周收入</div>
        <div class="income-section__value">{{ incomeStats.weekIncome.toLocaleString() }} <span class="income-unit">金币</span></div>
      </div>
      <div class="income-section">
        <div class="income-section__title">本月收入</div>
        <div class="income-section__value">{{ incomeStats.monthIncome.toLocaleString() }} <span class="income-unit">金币</span></div>
      </div>
      <div class="income-divider"></div>
      <div class="income-highlight" v-if="incomeStats.weekBestDay">
        <div class="income-highlight__label">本周收入最高</div>
        <div class="income-highlight__detail">{{ incomeStats.weekBestDay }} — <strong>{{ incomeStats.weekBestAmount.toLocaleString() }}</strong> 金币</div>
      </div>
      <div class="income-highlight" v-else>
        <div class="income-highlight__label">本周收入最高</div>
        <div class="income-highlight__detail" style="color: var(--text-muted)">暂无记录</div>
      </div>
      <div class="income-highlight" v-if="incomeStats.monthBestDay">
        <div class="income-highlight__label">本月收入最高</div>
        <div class="income-highlight__detail">{{ incomeStats.monthBestDay }} — <strong>{{ incomeStats.monthBestAmount.toLocaleString() }}</strong> 金币</div>
      </div>
      <div class="income-highlight" v-else>
        <div class="income-highlight__label">本月收入最高</div>
        <div class="income-highlight__detail" style="color: var(--text-muted)">暂无记录</div>
      </div>
    </div>
  </NModal>
</template>

<style scoped>
.magic-stat--gold {
  border-color: var(--border-gold-dim);
  background: linear-gradient(135deg, rgba(201, 168, 76, 0.08), rgba(201, 168, 76, 0.02));
}

.modal-field-label {
  display: block;
  font-family: var(--font-display);
  font-size: 0.7rem;
  font-weight: 600;
  color: var(--text-secondary);
  letter-spacing: 0.08em;
  text-transform: uppercase;
  margin-bottom: 6px;
}

.income-stats {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.income-section {
  text-align: center;
  padding: 16px;
  background: rgba(255, 255, 255, 0.03);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-lg);
}

.income-section__title {
  font-size: 0.75rem;
  font-family: var(--font-display);
  font-weight: 600;
  color: var(--text-secondary);
  letter-spacing: 0.08em;
  text-transform: uppercase;
  margin-bottom: 8px;
}

.income-section__value {
  font-size: 1.8rem;
  font-weight: 700;
  font-family: var(--font-display);
  color: var(--gold);
  text-shadow: 0 0 20px rgba(201, 168, 76, 0.2);
}

.income-unit {
  font-size: 0.8rem;
  color: var(--text-muted);
  font-weight: 400;
}

.income-divider {
  height: 1px;
  background: linear-gradient(90deg, transparent, var(--border-gold-dim), transparent);
  margin: 4px 0;
}

.income-highlight {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 16px;
  background: rgba(255, 255, 255, 0.02);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
}

.income-highlight__label {
  font-size: 0.8rem;
  color: var(--text-secondary);
  font-family: var(--font-display);
  font-weight: 600;
  letter-spacing: 0.05em;
}

.income-highlight__detail {
  font-size: 0.85rem;
  color: var(--text-primary);
}

.income-highlight__detail strong {
  color: var(--gold);
}
</style>
