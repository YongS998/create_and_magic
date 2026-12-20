<script setup lang="ts">
import { ref, computed, watch, onMounted, onUnmounted, nextTick } from 'vue'
const activeTab = ref('records')
import { useMessage, NSelect, NDatePicker, NDataTable, NModal, NSpin, NEmpty, NPagination } from 'naive-ui'
import * as echarts from 'echarts'
import request from '../utils/request'

const message = useMessage()

interface GameCharacter { id: number; name: string; accountRemark: string }
interface Quest {
  id: number; date: string; questName: string; characterId: number
  characterName: string; accountRemark: string; dispatched: number
  nextCharacterId: number | null; nextCharacterName: string | null; createdAt: string
}
interface DailyStat { date: string; count: number }
interface CharRank { characterId: number; characterName: string; count: number }
interface DispatchPeriod { id: number; characterId: number; startDate: string; endDate: string | null }
interface MonthlyStat {
  month: string; inProgress: boolean; questCount: number; excludedCount: number; rawCount: number
  characterDays: number; characterCount: number; avgCharacterCount: number; days: number
  probability: number | null; perDay: number | null; diffPercent: number | null; threshold: number
  verdict: string; blankDays: number; maxDrought: number; note: string
}
interface MonthlySummary {
  startMonth: string | null; currentMonth: string; hasPeriods: boolean; baselineRate: number | null
  totalQuests: number; totalRawQuests: number; excludedTotal: number; totalCharacterDays: number
  rule: string; anomalies: string[]
}

const characters = ref<GameCharacter[]>([])
const periods = ref<DispatchPeriod[]>([])
const quests = ref<Quest[]>([])
const dailyStats = ref<DailyStat[]>([])
const charRanking = ref<CharRank[]>([])
const lastAppearance = ref<{ hasRecord: boolean; daysAgo: number; lastDate: string | null }>({ hasRecord: false, daysAgo: 0, lastDate: null })
const loading = ref(false)
const saving = ref(false)
const chartRef = ref<HTMLDivElement>()
let chartInstance: echarts.ECharts | null = null

const filterCharacterId = ref<number | null>(null)
const filterDate = ref<number | null>(null)

const page = ref(1)
const pageSize = ref(7)

const monthlyStats = ref<MonthlyStat[]>([])
const monthlySummary = ref<MonthlySummary | null>(null)
const monthlyLoading = ref(false)

// 派遣中的角色 = 今天落在某个派遣期内
const dispatchedCharacterIds = computed(() => {
  const today = formatDateParam(Date.now())
  const ids = new Set<number>()
  periods.value.forEach(p => {
    const end = p.endDate || '9999-12-31'
    if (p.startDate <= today && today <= end) ids.add(p.characterId)
  })
  return ids
})

const characterOptionsAll = computed(() => characters.value.map(c => ({ label: c.name, value: c.id })))
const characterOptions = computed(() =>
  characters.value.filter(c => dispatchedCharacterIds.value.has(c.id)).map(c => ({ label: c.name, value: c.id })))
const charactersWithoutPeriod = computed(() => characters.value.filter(c => !dispatchedCharacterIds.value.has(c.id)))
const questNameOptions = [
  { label: '寒月木', value: '寒月木' },
  { label: '夕阳花', value: '夕阳花' },
  { label: '火龙草', value: '火龙草' },
  { label: '冰龙草', value: '冰龙草' },
  { label: '深海珊瑚', value: '深海珊瑚' }
]

const form = ref({ date: Date.now(), questName: '寒月木', characterId: null as number | null, accountRemark: '' })

const showNoLegendaryModal = ref(false)
const charactersWithoutLegendary = ref<{ id: number; name: string }[]>([])
const loadingNoLegendary = ref(false)

const filteredQuests = computed(() => quests.value.filter(q => {
  if (filterCharacterId.value && q.characterId !== filterCharacterId.value) return false
  if (filterDate.value && q.date !== formatDateParam(filterDate.value)) return false
  return true
}))

const groupedByDate = computed(() => {
  const map = new Map<string, Quest[]>()
  filteredQuests.value.forEach(q => {
    if (!map.has(q.date)) map.set(q.date, [])
    map.get(q.date)!.push(q)
  })
  return Array.from(map.entries()).sort((a, b) => b[0].localeCompare(a[0])).map(([date, items]) => ({ date, items }))
})

const pagedGroups = computed(() => {
  const start = (page.value - 1) * pageSize.value
  return groupedByDate.value.slice(start, start + pageSize.value)
})

watch([filterCharacterId, filterDate, pageSize], () => { page.value = 1 })

const legendaryDays = computed(() => new Set(quests.value.map(q => q.date)).size)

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

const fetchCharacters = async () => {
  try { characters.value = await request.get('/character/list') } catch { /* ignore */ }
}

const fetchPeriods = async () => {
  try { periods.value = await request.get('/character/dispatch-periods') } catch { /* ignore */ }
}

const fetchMonthlyStats = async () => {
  monthlyLoading.value = true
  try {
    const res = await request.get('/legendary/monthly-stats')
    monthlyStats.value = res.months || []
    monthlySummary.value = res.summary || null
  } catch { message.error('获取月度统计失败') }
  finally { monthlyLoading.value = false }
}

const fetchAll = async () => {
  loading.value = true
  try {
    // 列表一次拉全量：顶部统计与传说率始终是全量口径，筛选和分页都在前端做
    const [questsRes, statsRes, rankRes, lastRes] = await Promise.all([
      request.get('/legendary/list'),
      request.get('/legendary/daily-stats'),
      request.get('/legendary/character-ranking'),
      request.get('/legendary/last-appearance')
    ])
    quests.value = questsRes; dailyStats.value = statsRes; charRanking.value = rankRes; lastAppearance.value = lastRes
  } catch { message.error('获取数据失败') }
  finally { loading.value = false }
}

const handleSearch = () => { page.value = 1 }
const handleResetFilter = () => { filterCharacterId.value = null; filterDate.value = null; page.value = 1 }

// ---------------- 月度统计导出 ----------------

const monthlyColumns = ['月份', '传说数', '派遣号数', '天数', '传说概率', '平均每天', '比平均', '空白天数', '最长无传说', '判定', '说明']

const monthlyRows = computed(() => monthlyStats.value.map(m => [
  m.month + (m.inProgress ? '（进行中）' : ''),
  String(m.questCount),
  String(m.avgCharacterCount),
  String(m.days),
  m.probability == null ? '-' : m.probability.toFixed(2) + '%',
  m.perDay == null ? '-' : m.perDay.toFixed(2) + ' 条',
  m.diffPercent == null ? '-' : (m.diffPercent > 0 ? '+' : '') + m.diffPercent.toFixed(0) + '%',
  String(m.blankDays),
  m.maxDrought + ' 天',
  m.verdict,
  m.note
]))

const summaryLines = () => {
  const s = monthlySummary.value
  if (!s) return []
  return [
    `数据范围：${s.startMonth || '-'} ~ ${s.currentMonth}，共 ${s.totalQuests} 条传说任务（角色天 ${s.totalCharacterDays}）`,
    `平均传说概率：${s.baselineRate == null ? '-' : s.baselineRate.toFixed(2) + '%'}（传说数 ÷ 角色天；角色天 = 派遣号数 × 天数）`,
    `判定规则：${s.rule}`
  ].concat(s.anomalies.length ? [`判定异常月份：${s.anomalies.join('、')}`] : ['判定异常月份：无'])
    .concat(s.excludedTotal ? [`另有 ${s.excludedTotal} 条来自未填派遣期的角色，未计入统计`] : [])
}

const downloadCsv = () => {
  if (!monthlyStats.value.length) { message.warning('没有可导出的数据'); return }
  const esc = (v: string) => (/[",\n]/.test(v) ? `"${v.replace(/"/g, '""')}"` : v)
  const lines: string[] = ['# 传说任务月度统计']
  summaryLines().forEach(l => lines.push('# ' + l))
  lines.push(monthlyColumns.join(','))
  monthlyRows.value.forEach(r => lines.push(r.map(esc).join(',')))
  const csv = '\uFEFF' + lines.join('\r\n')
  const blob = new Blob([csv], { type: 'text/csv;charset=utf-8' })
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  const d = new Date()
  const stamp = `${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '0')}${String(d.getDate()).padStart(2, '0')}`
  a.href = url
  a.download = `传说任务月度统计_${stamp}.csv`
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
  message.success('CSV 已下载（Excel 可直接打开）')
}

const markdownText = () => {
  const lines: string[] = ['# 传说任务月度统计', '']
  summaryLines().forEach(l => lines.push('- ' + l))
  lines.push('', '| ' + monthlyColumns.join(' | ') + ' |')
  lines.push('|' + monthlyColumns.map(() => '---').join('|') + '|')
  monthlyRows.value.forEach(r => lines.push('| ' + r.map(v => v.replace(/\|/g, '/')).join(' | ') + ' |'))
  lines.push('', `> 导出时间：${new Date().toLocaleString('zh-CN')}`)
  return lines.join('\n')
}

const copyMarkdown = async () => {
  if (!monthlyStats.value.length) { message.warning('没有可导出的数据'); return }
  const text = markdownText()
  try {
    await navigator.clipboard.writeText(text)
    message.success('已复制 Markdown，可直接粘给 AI')
  } catch {
    const ta = document.createElement('textarea')
    ta.value = text
    document.body.appendChild(ta)
    ta.select()
    document.execCommand('copy')
    document.body.removeChild(ta)
    message.success('已复制 Markdown')
  }
}

const handleAdd = async () => {
  if (!form.value.questName.trim()) { message.warning('请输入任务名称'); return }
  if (!form.value.characterId) { message.warning('请选择角色'); return }
  saving.value = true
  try {
    await request.post('/legendary/create', {
      date: formatDateParam(form.value.date),
      questName: form.value.questName,
      characterId: form.value.characterId,
      accountRemark: form.value.accountRemark || null
    })
    message.success('传说任务已记录')
    form.value.questName = '寒月木'
    form.value.accountRemark = ''
    await fetchAll(); updateChart(); fetchMonthlyStats()
  } catch { message.error('添加失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try { await request.delete(`/legendary/delete/${id}`); message.success('已删除'); await fetchAll(); updateChart(); fetchMonthlyStats() }
  catch { message.error('删除失败') }
}

const handleDispatchToggle = async (quest: Quest) => {
  const newDispatched = quest.dispatched === 1 ? 0 : 1
  try { await request.put(`/legendary/dispatch/${quest.id}`, { dispatched: newDispatched }); quest.dispatched = newDispatched }
  catch { message.error('更新失败') }
}

const availableCharacters = (quest: Quest) => characterOptions.value.filter(opt => {
  if (opt.value === quest.characterId) return false
  return quests.value.some(q => q.date === quest.date && q.characterId === opt.value && q.dispatched === 0)
})

const handleNextCharacterChange = async (quest: Quest, nextCharId: number | null) => {
  try {
    await request.put(`/legendary/dispatch/${quest.id}`, { dispatched: quest.dispatched, nextCharacterId: nextCharId })
    quest.nextCharacterId = nextCharId
    quest.nextCharacterName = nextCharId ? characters.value.find(c => c.id === nextCharId)?.name || null : null
  } catch { message.error('更新失败') }
}

const fetchCharactersWithoutLegendary = async () => {
  loadingNoLegendary.value = true
  try {
    charactersWithoutLegendary.value = await request.get('/legendary/characters-without-legendary')
    showNoLegendaryModal.value = true
  } catch { message.error('获取数据失败') }
  finally { loadingNoLegendary.value = false }
}

function hexToRgba(hex: string, alpha: number): string {
  const r = parseInt(hex.slice(1, 3), 16)
  const g = parseInt(hex.slice(3, 5), 16)
  const b = parseInt(hex.slice(5, 7), 16)
  return `rgba(${r}, ${g}, ${b}, ${alpha})`
}

const initChart = () => {
  if (!chartRef.value || !dailyStats.value.length) return
  if (chartInstance) chartInstance.dispose()
  const style = getComputedStyle(document.documentElement)
  const bgCard = style.getPropertyValue('--bg-card').trim() || '#151b35'
  const textPrimary = style.getPropertyValue('--text-primary').trim() || '#e8e0d0'
  const textMuted = style.getPropertyValue('--text-muted').trim() || '#5a5550'
  const borderGold = style.getPropertyValue('--border-gold-dim').trim() || 'rgba(201, 168, 76, 0.3)'
  const borderSubtle = style.getPropertyValue('--border-subtle').trim() || 'rgba(255,255,255,0.04)'
  const amber = style.getPropertyValue('--amber').trim() || '#d4a574'
  chartInstance = echarts.init(chartRef.value)
  chartInstance.setOption({
    grid: { left: 50, right: 20, top: 20, bottom: 30 },
    tooltip: { trigger: 'axis', backgroundColor: bgCard, borderColor: borderGold, textStyle: { color: textPrimary, fontSize: 12 } },
    xAxis: { type: 'category', data: dailyStats.value.map(s => s.date), axisLine: { lineStyle: { color: borderGold } }, axisLabel: { color: textMuted, fontSize: 11 }, splitLine: { show: false } },
    yAxis: { type: 'value', minInterval: 1, axisLine: { show: false }, axisLabel: { color: textMuted, fontSize: 11 }, splitLine: { lineStyle: { color: borderSubtle, type: 'dashed' } } },
    series: [{
      name: '传说任务', type: 'line', data: dailyStats.value.map(s => s.count),
      smooth: true, symbol: 'circle', symbolSize: 6,
      lineStyle: { color: amber, width: 2 },
      itemStyle: { color: amber },
      areaStyle: { color: { type: 'linear', x: 0, y: 0, x2: 0, y2: 1, colorStops: [{ offset: 0, color: hexToRgba(amber, 0.25) }, { offset: 1, color: hexToRgba(amber, 0.02) }] } }
    }]
  })
}

const updateChart = () => {
  if (!chartInstance || !dailyStats.value.length) { chartInstance?.clear(); return }
  chartInstance.setOption({ xAxis: { data: dailyStats.value.map(s => s.date) }, series: [{ data: dailyStats.value.map(s => s.count) }] })
}

const handleResize = () => chartInstance?.resize()
let themeObserver: MutationObserver | null = null

onMounted(async () => {
  await Promise.all([fetchCharacters(), fetchPeriods(), fetchAll(), fetchMonthlyStats()])
  await nextTick()
  if (dailyStats.value.length > 0) { initChart(); themeObserver = observeTheme() }
  window.addEventListener('resize', handleResize)
})

function observeTheme() {
  const obs = new MutationObserver(() => {
    if (chartInstance) { chartInstance.dispose(); chartInstance = null; initChart() }
  })
  obs.observe(document.documentElement, { attributes: true, attributeFilter: ['data-theme'] })
  return obs
}

onUnmounted(() => { chartInstance?.dispose(); window.removeEventListener('resize', handleResize); themeObserver?.disconnect() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">◇</div>
        <div>
          <div class="magic-page-header__title">传说任务</div>
          <div class="magic-page-header__subtitle">追踪每日传说的降临</div>
        </div>
      </div>
      <!-- Days without legendary -->
      <div v-if="lastAppearance.hasRecord" class="legendary-drought" :class="{ warning: lastAppearance.daysAgo >= 3 }">
        <span class="legendary-drought__label">已过</span>
        <span class="legendary-drought__count">{{ lastAppearance.daysAgo }}</span>
        <span class="legendary-drought__label">天无传说</span>
      </div>
    </div>

    <!-- Quick Add -->
    <div class="magic-quick-form" style="margin-bottom: 20px">
      <div class="magic-quick-form__title">◇ 快速录入</div>
      <div class="quick-form-grid">
        <div class="quick-form-field">
          <label class="quick-form-label">日期</label>
          <NDatePicker v-model:value="form.date" type="date" />
        </div>
        <div class="quick-form-field">
          <label class="quick-form-label">任务</label>
          <NSelect v-model:value="form.questName" :options="questNameOptions" placeholder="选择" />
        </div>
        <div class="quick-form-field">
          <label class="quick-form-label">角色</label>
          <NSelect v-model:value="form.characterId" :options="characterOptions" placeholder="选择角色" clearable />
        </div>
        <div class="quick-form-field">
          <label class="quick-form-label">备注</label>
          <n-input v-model:value="form.accountRemark" placeholder="备注" />
        </div>
        <div class="quick-form-field quick-form-field--action">
          <button class="magic-btn magic-btn--primary" @click="handleAdd" :disabled="!form.characterId || saving">
            {{ saving ? '...' : '✦ 添加' }}
          </button>
        </div>
      </div>
      <div style="margin-top: 10px; text-align: right">
        <button class="magic-btn magic-btn--small" @click="fetchCharactersWithoutLegendary">查看未出现传说的角色</button>
      </div>
      <div v-if="charactersWithoutPeriod.length" class="legendary-hint">
        ⚠ {{ charactersWithoutPeriod.length }} 个角色当前不在派遣中（没填派遣期，或派遣期已结束），不会出现在上面的角色下拉里，也不计入传说率。
        <router-link to="/character" class="legendary-hint__link">去角色管理填写</router-link>
      </div>
    </div>

    <!-- Filter -->
    <div class="magic-filter" style="margin-bottom: 20px">
      <span class="magic-filter__label">筛选</span>
      <div class="magic-filter__group">
        <NSelect v-model:value="filterCharacterId" :options="characterOptionsAll" placeholder="角色" style="width: 180px" clearable />
      </div>
      <div class="magic-filter__group">
        <NDatePicker v-model:value="filterDate" type="date" clearable style="width: 160px" />
      </div>
      <button class="magic-btn magic-btn--small" @click="handleSearch">搜索</button>
      <button class="magic-btn magic-btn--small" @click="handleResetFilter">重置</button>
    </div>

    <!-- Stats -->
    <div class="magic-stats" style="margin-bottom: 20px">
      <div class="magic-stat">
        <div class="magic-stat__icon">📜</div>
        <div class="magic-stat__value">{{ quests.length }}</div>
        <div class="magic-stat__label">总传说任务</div>
      </div>
      <div class="magic-stat">
        <div class="magic-stat__icon">👥</div>
        <div class="magic-stat__value">{{ characterOptions.length }}</div>
        <div class="magic-stat__label">派遣中角色</div>
      </div>
      <div class="magic-stat">
        <div class="magic-stat__icon">📅</div>
        <div class="magic-stat__value">{{ legendaryDays }}</div>
        <div class="magic-stat__label">有传说天数</div>
      </div>
      <div class="magic-stat">
        <div class="magic-stat__icon">◈</div>
        <div class="magic-stat__value">{{ monthlySummary?.baselineRate == null ? '-' : monthlySummary.baselineRate.toFixed(2) + '%' }}</div>
        <div class="magic-stat__label">平均传说概率</div>
      </div>
    </div>

    <!-- Chart -->
    <div class="magic-card" v-if="dailyStats.length > 0" style="margin-bottom: 20px">
      <div class="magic-card__header">
        <div class="magic-card__title">每日传说任务趋势</div>
      </div>
      <div ref="chartRef" style="width: 100%; height: 300px"></div>
    </div>

    <!-- Tabs: Records / Ranking -->
    <div class="magic-card">
      <div class="legendary-tabs">
        <div class="legendary-tabs__header">
          <button class="legendary-tab" :class="{ active: activeTab === 'records' }" @click="activeTab = 'records'">全部记录</button>
          <button class="legendary-tab" :class="{ active: activeTab === 'ranking' }" @click="activeTab = 'ranking'">角色排行榜</button>
          <button class="legendary-tab" :class="{ active: activeTab === 'monthly' }" @click="activeTab = 'monthly'">月度统计</button>
        </div>
      </div>

      <!-- Records tab -->
      <div v-show="activeTab === 'records'">
        <div v-if="loading" class="magic-empty"><div class="magic-empty__icon">◈</div><div class="magic-empty__text">加载中...</div></div>
        <div v-else-if="groupedByDate.length === 0" class="magic-empty"><div class="magic-empty__icon">◇</div><div class="magic-empty__text">暂无记录</div></div>
        <div v-else style="display: flex; flex-direction: column; gap: 12px">
          <div v-for="group in pagedGroups" :key="group.date" class="legendary-group">
            <div class="legendary-group__head">
              <span class="legendary-group__date">{{ formatDisplayDate(group.date) }}</span>
              <span class="magic-tag magic-tag--gold">{{ group.items.length }} 条</span>
            </div>
            <div v-for="item in group.items" :key="item.id" class="legendary-item">
              <div class="legendary-item__info">
                <span class="magic-tag" :class="item.dispatched === 1 ? 'magic-tag--green' : 'magic-tag--amber'">
                  {{ item.dispatched === 1 ? '已派遣' : '未派遣' }}
                </span>
                <span class="magic-tag magic-tag--gold">{{ item.questName }}</span>
                <span class="legendary-item__char">{{ item.characterName }}</span>
                <span v-if="item.nextCharacterId" class="legendary-item__next">→ {{ item.nextCharacterName }}</span>
                <span v-if="item.accountRemark" class="legendary-item__remark">{{ item.accountRemark }}</span>
              </div>
              <div class="legendary-item__actions">
                <NSelect
                  v-if="item.dispatched === 1"
                  v-model:value="item.nextCharacterId"
                  :options="availableCharacters(item)"
                  placeholder="完成后给谁"
                  size="tiny"
                  style="width: 130px"
                  clearable
                  @update:value="(val) => handleNextCharacterChange(item, val)"
                />
                <button class="magic-btn magic-btn--small" @click="handleDispatchToggle(item)">
                  {{ item.dispatched === 1 ? '撤销' : '派遣' }}
                </button>
                <button class="magic-btn magic-btn--small magic-btn--danger" @click="handleDelete(item.id)">删除</button>
              </div>
            </div>
          </div>
        </div>
        <div v-if="groupedByDate.length > 0" class="legendary-pager">
          <NPagination
            v-model:page="page"
            v-model:page-size="pageSize"
            :item-count="groupedByDate.length"
            :page-sizes="[7, 15, 30]"
            show-size-picker
            :page-slot="7"
          />
          <span class="legendary-pager__hint">共 {{ groupedByDate.length }} 天 / {{ filteredQuests.length }} 条</span>
        </div>
      </div>

      <!-- Ranking tab -->
      <div v-show="activeTab === 'ranking'">
        <NDataTable :columns="charColumns" :data="charRanking" :bordered="false" size="small" :pagination="false" />
      </div>

      <!-- Monthly stats tab -->
      <div v-show="activeTab === 'monthly'">
        <div class="monthly-toolbar">
          <div class="monthly-toolbar__summary">
            <template v-if="monthlySummary">
              平均传说概率 {{ monthlySummary.baselineRate == null ? '-' : monthlySummary.baselineRate.toFixed(2) + '%' }}
              · 角色天 {{ monthlySummary.totalCharacterDays }}
              · 共 {{ monthlySummary.totalQuests }} 条
            </template>
          </div>
          <div class="monthly-toolbar__actions">
            <button class="magic-btn magic-btn--small" @click="downloadCsv">⤓ 下载 CSV</button>
            <button class="magic-btn magic-btn--small" @click="copyMarkdown">⧉ 复制 Markdown</button>
          </div>
        </div>
        <div v-if="monthlySummary && !monthlySummary.hasPeriods" class="legendary-hint" style="margin-bottom: 12px">
          ⚠ 还没有任何派遣期，传说率无法计算。<router-link to="/character" class="legendary-hint__link">去角色管理填写</router-link>
        </div>
        <NSpin :show="monthlyLoading">
          <div v-if="monthlyStats.length === 0" class="magic-empty"><div class="magic-empty__icon">◇</div><div class="magic-empty__text">暂无月度数据</div></div>
          <div v-else class="monthly-table-wrap">
            <table class="monthly-table">
              <thead>
                <tr><th v-for="c in monthlyColumns" :key="c">{{ c }}</th></tr>
              </thead>
              <tbody>
                <tr v-for="(row, i) in monthlyRows" :key="monthlyStats[i].month" :class="'monthly-verdict--' + monthlyStats[i].verdict">
                  <td v-for="(cell, j) in row" :key="j">{{ cell }}</td>
                </tr>
              </tbody>
            </table>
          </div>
        </NSpin>
        <div v-if="monthlySummary" class="monthly-note">{{ monthlySummary.rule }}</div>
      </div>
    </div>

    <!-- No Legendary Modal -->
    <NModal v-model:show="showNoLegendaryModal" preset="card" title="◇ 未出现传说的角色" style="max-width: 500px; width: 90vw">
      <NSpin :show="loadingNoLegendary">
        <NEmpty v-if="charactersWithoutLegendary.length === 0" description="所有角色都已出现过传说任务" />
        <div v-else style="display: flex; flex-direction: column; gap: 8px">
          <div v-for="char in charactersWithoutLegendary" :key="char.id" class="no-legendary-char">
            <span>◇</span>
            <span>{{ char.name }}</span>
          </div>
        </div>
      </NSpin>
    </NModal>
  </div>
</template>

<style scoped>
.legendary-drought {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 14px;
  border: 1px solid rgba(201, 168, 76, 0.2);
  border-radius: var(--radius-md);
  background: rgba(201, 168, 76, 0.04);
}

.legendary-drought.warning {
  border-color: rgba(192, 64, 80, 0.3);
  background: rgba(192, 64, 80, 0.08);
}

.legendary-drought__label {
  font-size: 0.75rem;
  color: var(--text-secondary);
}

.legendary-drought__count {
  font-family: var(--font-display);
  font-size: 1.4rem;
  font-weight: 700;
  color: var(--text-gold-bright);
}

.legendary-drought.warning .legendary-drought__count {
  color: var(--ruby-light);
}

.quick-form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
  gap: 12px;
  align-items: end;
}

.quick-form-label {
  display: block;
  font-family: var(--font-display);
  font-size: 0.65rem;
  color: var(--text-secondary);
  letter-spacing: 0.08em;
  text-transform: uppercase;
  margin-bottom: 4px;
}

.quick-form-field--action {
  display: flex;
  align-items: flex-end;
}

.legendary-tabs {
  margin-bottom: 16px;
}

.legendary-tabs__header {
  display: flex;
  gap: 4px;
  border-bottom: 1px solid var(--border-subtle);
}

.legendary-tab {
  padding: 8px 20px;
  background: none;
  border: none;
  color: var(--text-muted);
  font-family: var(--font-display);
  font-size: 0.75rem;
  letter-spacing: 0.06em;
  cursor: pointer;
  border-bottom: 2px solid transparent;
  transition: all 0.3s;
  margin-bottom: -1px;
}

.legendary-tab.active {
  color: var(--text-gold);
  border-bottom-color: var(--gold);
}

.legendary-tab:hover:not(.active) {
  color: var(--text-secondary);
}

.legendary-group {
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  overflow: hidden;
}

.legendary-group__head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 14px;
  background: rgba(255, 255, 255, 0.02);
  border-bottom: 1px solid var(--border-subtle);
}

.legendary-group__date {
  font-family: var(--font-display);
  font-size: 0.9rem;
  font-weight: 600;
  color: var(--text-primary);
}

.legendary-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 14px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.03);
  gap: 12px;
  flex-wrap: wrap;
}

.legendary-item:last-child { border-bottom: none; }

.legendary-item__info {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-wrap: wrap;
}

.legendary-item__char {
  font-weight: 500;
  font-size: 0.85rem;
}

.legendary-item__next {
  color: var(--emerald-light);
  font-size: 0.8rem;
}

.legendary-item__remark {
  color: var(--text-muted);
  font-size: 0.8rem;
}

.legendary-item__actions {
  display: flex;
  align-items: center;
  gap: 6px;
  flex-wrap: wrap;
}

.no-legendary-char {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 0;
  border-bottom: 1px solid var(--border-subtle);
  font-size: 0.9rem;
  color: var(--text-primary);
}

.no-legendary-char:first-child { padding-top: 0; }
.no-legendary-char:last-child { border-bottom: none; padding-bottom: 0; }

.no-legendary-char span:first-child {
  color: var(--gold);
  font-size: 0.7rem;
}

.legendary-hint {
  margin-top: 10px;
  padding: 8px 12px;
  border: 1px solid rgba(212, 165, 116, 0.28);
  border-radius: var(--radius-md);
  background: rgba(212, 165, 116, 0.07);
  font-size: 0.78rem;
  color: var(--text-secondary);
}

.legendary-hint__link {
  color: var(--text-gold);
  margin-left: 6px;
}

.legendary-pager {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
  margin-top: 16px;
  padding-top: 12px;
  border-top: 1px solid var(--border-subtle);
}

.legendary-pager__hint {
  font-size: 0.75rem;
  color: var(--text-muted);
}

.monthly-toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
  margin-bottom: 12px;
}

.monthly-toolbar__summary {
  font-size: 0.8rem;
  color: var(--text-secondary);
}

.monthly-toolbar__actions {
  display: flex;
  gap: 8px;
}

.monthly-table-wrap {
  overflow-x: auto;
}

.monthly-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.8rem;
}

.monthly-table th,
.monthly-table td {
  padding: 8px 10px;
  text-align: left;
  border-bottom: 1px solid var(--border-subtle);
  white-space: nowrap;
}

.monthly-table th {
  font-family: var(--font-display);
  font-size: 0.7rem;
  letter-spacing: 0.06em;
  color: var(--text-secondary);
  background: rgba(255, 255, 255, 0.02);
}

.monthly-table td:last-child,
.monthly-table th:last-child {
  white-space: normal;
  min-width: 240px;
  color: var(--text-muted);
}

.monthly-verdict--偏低 td {
  color: var(--ruby-light);
}

.monthly-verdict--偏高 td {
  color: var(--amber);
}

.monthly-note {
  margin-top: 12px;
  font-size: 0.72rem;
  color: var(--text-muted);
}
</style>
