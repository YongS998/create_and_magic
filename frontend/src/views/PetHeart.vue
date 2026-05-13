<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted, nextTick } from 'vue'
const activeTab = ref('records')
import { useMessage, NSelect, NDatePicker, NDataTable } from 'naive-ui'
import * as echarts from 'echarts'
import request from '../utils/request'

const message = useMessage()

interface GameCharacter { id: number; name: string; accountRemark: string }
interface PetHeartRecord {
  id: number; date: string; characterId: number; characterName: string
  count: number; accountRemark: string; createdAt: string
}
interface DailyStat { date: string; count: number }
interface CharRank { characterId: number; characterName: string; count: number }

const characters = ref<GameCharacter[]>([])
const records = ref<PetHeartRecord[]>([])
const dailyStats = ref<DailyStat[]>([])
const charRanking = ref<CharRank[]>([])
const loading = ref(false)
const saving = ref(false)
const chartRef = ref<HTMLDivElement>()
let chartInstance: echarts.ECharts | null = null

const filterCharacterId = ref<number | null>(null)
const filterDate = ref<number | null>(null)

const characterOptions = computed(() => characters.value.map(c => ({ label: c.name, value: c.id })))

const form = ref({ date: Date.now() })

interface CharFormItem { selected: boolean; count: number; remark: string }
const charFormMap = ref<Record<number, CharFormItem>>({})

function initCharForms() {
  const map: Record<number, CharFormItem> = {}
  characters.value.forEach(c => {
    map[c.id] = { selected: false, count: 1, remark: '牛之心' }
  })
  charFormMap.value = map
}

function toggleChar(id: number) {
  const item = charFormMap.value[id]
  if (item) item.selected = !item.selected
}

const selectedCount = computed(() =>
  Object.values(charFormMap.value).filter(v => v.selected).length
)

const handleBatchAdd = async () => {
  const records = Object.entries(charFormMap.value)
    .filter(([_, v]) => v.selected)
    .map(([id, v]) => ({
      characterId: Number(id),
      count: v.count,
      accountRemark: v.remark || null
    }))
  if (records.length === 0) { message.warning('请选择角色'); return }
  saving.value = true
  try {
    await request.post('/pet-heart/batch-create', {
      date: formatDateParam(form.value.date),
      records
    })
    message.success(`已为 ${records.length} 个角色添加宠物之心`)
    // reset all
    Object.values(charFormMap.value).forEach(v => { v.selected = false; v.count = 1; v.remark = '牛之心' })
    await fetchAll(); updateChart()
  } catch { message.error('批量添加失败') }
  finally { saving.value = false }
}

const groupedByDate = computed(() => {
  const map = new Map<string, PetHeartRecord[]>()
  records.value.forEach(r => {
    if (!map.has(r.date)) map.set(r.date, [])
    map.get(r.date)!.push(r)
  })
  return Array.from(map.entries()).sort((a, b) => b[0].localeCompare(a[0])).map(([date, items]) => ({ date, items }))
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

const fetchCharacters = async () => {
  try { characters.value = await request.get('/character/list') } catch { /* ignore */ }
}

const fetchAll = async () => {
  loading.value = true
  try {
    const params: Record<string, string | number> = {}
    if (filterCharacterId.value) params.characterId = filterCharacterId.value
    if (filterDate.value) params.date = formatDateParam(filterDate.value)
    const [recordsRes, statsRes, rankRes] = await Promise.all([
      request.get('/pet-heart/list', { params }),
      request.get('/pet-heart/daily-stats'),
      request.get('/pet-heart/character-ranking')
    ])
    records.value = recordsRes; dailyStats.value = statsRes; charRanking.value = rankRes
  } catch { message.error('获取数据失败') }
  finally { loading.value = false }
}

const handleSearch = () => { fetchAll() }
const handleResetFilter = () => { filterCharacterId.value = null; filterDate.value = null; fetchAll() }

const handleDelete = async (id: number) => {
  try { await request.delete(`/pet-heart/delete/${id}`); message.success('已删除'); await fetchAll(); updateChart() }
  catch { message.error('删除失败') }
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
  const rubyLight = style.getPropertyValue('--ruby-light').trim() || '#e06090'
  chartInstance = echarts.init(chartRef.value)
  chartInstance.setOption({
    grid: { left: 50, right: 20, top: 20, bottom: 30 },
    tooltip: { trigger: 'axis', backgroundColor: bgCard, borderColor: borderGold, textStyle: { color: textPrimary, fontSize: 12 } },
    xAxis: { type: 'category', data: dailyStats.value.map(s => s.date), axisLine: { lineStyle: { color: borderGold } }, axisLabel: { color: textMuted, fontSize: 11 }, splitLine: { show: false } },
    yAxis: { type: 'value', minInterval: 1, axisLine: { show: false }, axisLabel: { color: textMuted, fontSize: 11 }, splitLine: { lineStyle: { color: borderSubtle, type: 'dashed' } } },
    series: [{
      name: '宠物之心', type: 'line', data: dailyStats.value.map(s => s.count),
      smooth: true, symbol: 'circle', symbolSize: 6,
      lineStyle: { color: rubyLight, width: 2 },
      itemStyle: { color: rubyLight },
      areaStyle: { color: { type: 'linear', x: 0, y: 0, x2: 0, y2: 1, colorStops: [{ offset: 0, color: hexToRgba(rubyLight, 0.25) }, { offset: 1, color: hexToRgba(rubyLight, 0.02) }] } }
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
  await fetchCharacters(); initCharForms(); await fetchAll(); await nextTick()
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
        <div class="magic-page-header__icon">♥</div>
        <div>
          <div class="magic-page-header__title">宠物之心</div>
          <div class="magic-page-header__subtitle">记录每一颗心的降临</div>
        </div>
      </div>
    </div>

    <!-- Batch Add -->
    <div class="magic-quick-form" style="margin-bottom: 20px">
      <div class="magic-quick-form__title">♥ 批量录入</div>

      <!-- Date (shared) -->
      <div class="batch-fields">
        <div class="batch-field" style="min-width: 180px">
          <label class="quick-form-label">日期</label>
          <NDatePicker v-model:value="form.date" type="date" style="width: 100%" />
        </div>
      </div>

      <!-- Character Grid -->
      <div class="char-grid">
        <div
          v-for="char in characters"
          :key="char.id"
          class="char-card"
          :class="{ selected: charFormMap[char.id]?.selected }"
          @click="toggleChar(char.id)"
        >
          <div class="char-card__check">{{ charFormMap[char.id]?.selected ? '✓' : '' }}</div>
          <div class="char-card__name">{{ char.name }}</div>
          <div v-if="charFormMap[char.id]?.selected" class="char-card__fields" @click.stop>
            <div class="char-card__field-row">
              <span class="char-card__field-label">次</span>
              <input
                v-model="charFormMap[char.id].count"
                type="number"
                min="1"
                class="char-card__count"
                @click.stop
              />
            </div>
            <div class="char-card__field-row">
              <span class="char-card__field-label">注</span>
              <input
                v-model="charFormMap[char.id].remark"
                class="char-card__remark"
                placeholder="备注"
                @click.stop
              />
            </div>
          </div>
        </div>
      </div>

      <!-- Submit -->
      <div class="batch-footer">
        <span class="batch-selected">已选择 <strong>{{ selectedCount }}</strong> 个角色</span>
        <button class="magic-btn magic-btn--primary" @click="handleBatchAdd" :disabled="selectedCount === 0 || saving">
          <span v-if="saving" class="loading-spinner"></span>
          <span v-else>♥ 批量添加</span>
        </button>
      </div>
    </div>

    <!-- Filter -->
    <div class="magic-filter" style="margin-bottom: 20px">
      <span class="magic-filter__label">筛选</span>
      <div class="magic-filter__group">
        <NSelect v-model:value="filterCharacterId" :options="characterOptions" placeholder="角色" style="width: 180px" clearable />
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
        <div class="magic-stat__icon">💗</div>
        <div class="magic-stat__value">{{ records.reduce((sum, r) => sum + r.count, 0) }}</div>
        <div class="magic-stat__label">总获得数</div>
      </div>
      <div class="magic-stat">
        <div class="magic-stat__icon">👥</div>
        <div class="magic-stat__value">{{ charRanking.length }}</div>
        <div class="magic-stat__label">角色数</div>
      </div>
      <div class="magic-stat">
        <div class="magic-stat__icon">📅</div>
        <div class="magic-stat__value">{{ dailyStats.length }}</div>
        <div class="magic-stat__label">记录天数</div>
      </div>
    </div>

    <!-- Chart -->
    <div class="magic-card" v-if="dailyStats.length > 0" style="margin-bottom: 20px">
      <div class="magic-card__header">
        <div class="magic-card__title">每日宠物之心获得趋势</div>
      </div>
      <div ref="chartRef" style="width: 100%; height: 300px"></div>
    </div>

    <!-- Records & Ranking -->
    <div class="magic-card">
      <div class="heart-tabs">
        <div class="heart-tabs__header">
          <button class="heart-tab" :class="{ active: activeTab === 'records' }" @click="activeTab = 'records'">全部记录</button>
          <button class="heart-tab" :class="{ active: activeTab === 'ranking' }" @click="activeTab = 'ranking'">角色排行榜</button>
        </div>
      </div>

      <div v-show="activeTab === 'records'">
        <div v-if="loading" class="magic-empty"><div class="magic-empty__icon">◈</div><div class="magic-empty__text">加载中...</div></div>
        <div v-else-if="groupedByDate.length === 0" class="magic-empty"><div class="magic-empty__icon">♥</div><div class="magic-empty__text">暂无记录</div></div>
        <div v-else style="display: flex; flex-direction: column; gap: 12px">
          <div v-for="group in groupedByDate" :key="group.date" class="heart-group">
            <div class="heart-group__head">
              <span class="heart-group__date">{{ formatDisplayDate(group.date) }}</span>
              <span class="magic-tag magic-tag--gold">{{ group.items.reduce((s, r) => s + r.count, 0) }} 次</span>
            </div>
            <div v-for="item in group.items" :key="item.id" class="heart-item">
              <div class="heart-item__info">
                <span class="heart-item__char">{{ item.characterName }}</span>
                <span class="magic-tag magic-tag--green">x{{ item.count }}</span>
                <span v-if="item.accountRemark" class="heart-item__remark">{{ item.accountRemark }}</span>
              </div>
              <button class="magic-btn magic-btn--small magic-btn--danger" @click="handleDelete(item.id)">删除</button>
            </div>
          </div>
        </div>
      </div>

      <div v-show="activeTab === 'ranking'">
        <NDataTable :columns="charColumns" :data="charRanking" :bordered="false" size="small" :pagination="false" />
      </div>
    </div>
  </div>
</template>

<style scoped>
.quick-form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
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

.heart-tabs { margin-bottom: 16px; }
.heart-tabs__header {
  display: flex;
  gap: 4px;
  border-bottom: 1px solid var(--border-subtle);
}
.heart-tab {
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
.heart-tab.active {
  color: var(--text-gold);
  border-bottom-color: var(--gold);
}
.heart-tab:hover:not(.active) { color: var(--text-secondary); }

.heart-group {
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  overflow: hidden;
}
.heart-group__head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 14px;
  background: rgba(255, 255, 255, 0.02);
  border-bottom: 1px solid var(--border-subtle);
}
.heart-group__date {
  font-family: var(--font-display);
  font-size: 0.9rem;
  font-weight: 600;
  color: var(--text-primary);
}
.heart-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 14px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.03);
  gap: 12px;
}
.heart-item:last-child { border-bottom: none; }
.heart-item__info {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-wrap: wrap;
}
.heart-item__char { font-weight: 500; font-size: 0.85rem; }
.heart-item__remark { color: var(--text-muted); font-size: 0.8rem; }

/* ---- Batch Add ---- */
.batch-fields {
  display: flex;
  gap: 12px;
  margin-bottom: 20px;
  align-items: end;
}
.batch-field {
  min-width: 140px;
  flex-shrink: 0;
}

.char-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(130px, 1fr));
  gap: 8px;
  margin-bottom: 16px;
}
.char-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
  padding: 10px 8px 8px;
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  background: rgba(255, 255, 255, 0.02);
  cursor: pointer;
  transition: all 0.2s;
  position: relative;
  user-select: none;
}
.char-card:hover {
  border-color: var(--border-gold-dim);
  background: rgba(201, 168, 76, 0.06);
}
.char-card.selected {
  border-color: var(--border-gold);
  background: rgba(201, 168, 76, 0.1);
  box-shadow: 0 0 12px rgba(201, 168, 76, 0.15);
}
.char-card__check {
  position: absolute;
  top: 3px;
  right: 5px;
  font-size: 0.55rem;
  color: var(--gold);
  font-weight: 700;
  width: 13px;
  height: 13px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  background: rgba(201, 168, 76, 0.2);
}
.char-card.selected .char-card__check {
  background: var(--gold);
  color: var(--bg-deep);
}
.char-card__name {
  font-size: 0.75rem;
  color: var(--text-secondary);
  text-align: center;
  line-height: 1.3;
  word-break: break-all;
  max-width: 100%;
}
.char-card.selected .char-card__name {
  color: var(--text-gold);
  font-weight: 600;
}

/* Per-character fields inside card */
.char-card__fields {
  display: flex;
  flex-direction: column;
  gap: 3px;
  width: 100%;
  margin-top: 2px;
  cursor: default;
}
.char-card__field-row {
  display: flex;
  align-items: center;
  gap: 3px;
}
.char-card__field-label {
  font-size: 0.55rem;
  color: var(--text-muted);
  width: 12px;
  flex-shrink: 0;
  text-align: center;
}
.char-card__count {
  flex: 1;
  min-width: 0;
  padding: 2px 4px;
  border: 1px solid var(--border-subtle);
  border-radius: 3px;
  background: rgba(255, 255, 255, 0.05);
  color: var(--text-primary);
  font-size: 0.7rem;
  text-align: center;
  outline: none;
  -moz-appearance: textfield;
}
.char-card__count::-webkit-outer-spin-button,
.char-card__count::-webkit-inner-spin-button {
  -webkit-appearance: none;
  margin: 0;
}
.char-card__count:focus {
  border-color: var(--border-gold-dim);
}
.char-card__remark {
  flex: 1;
  min-width: 0;
  padding: 2px 4px;
  border: 1px solid var(--border-subtle);
  border-radius: 3px;
  background: rgba(255, 255, 255, 0.05);
  color: var(--text-primary);
  font-size: 0.65rem;
  outline: none;
}
.char-card__remark::placeholder {
  color: var(--text-muted);
  font-size: 0.6rem;
}
.char-card__remark:focus {
  border-color: var(--border-gold-dim);
}

.batch-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 4px;
}
.batch-selected {
  font-size: 0.8rem;
  color: var(--text-muted);
}
.batch-selected strong {
  color: var(--text-gold);
  font-family: var(--font-display);
}

.loading-spinner {
  display: inline-block;
  width: 18px;
  height: 18px;
  border: 2px solid rgba(0, 0, 0, 0.2);
  border-top-color: var(--bg-deep);
  border-radius: 50%;
  animation: spin 0.6s linear infinite;
}
@keyframes spin {
  to { transform: rotate(360deg); }
}
</style>
