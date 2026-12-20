<script setup lang="ts">
import { ref, onMounted, computed } from 'vue'
import {
  useMessage, NModal, NSpin, NForm, NFormItem,
  NInput, NInputNumber, NSelect, NDatePicker, NRadioGroup, NRadio,
  NPopconfirm
} from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

// ---- Types ----
interface CombatMistakeRecord {
  id: number
  categoryId: number
  categoryName: string
  categoryColor: string
  battleDate: string
  opponent: string
  outcome: number
  mistakeDescription: string
  rootCause: string
  improvementPlan: string
  status: number
  lessonLearned: string
  createdAt: string
  updatedAt: string
}

interface MistakeCategory {
  id: number
  name: string
  color: string
  sortOrder: number
  createdAt: string
}

interface StatsData {
  totalCount: number
  pendingCount: number
  improvedCount: number
  verifiedCount: number
  improvementRate: number
  categoryDistribution: Array<{
    categoryId: number
    categoryName: string
    color: string
    count: number
  }>
}

// ---- State ----
const records = ref<CombatMistakeRecord[]>([])
const categories = ref<MistakeCategory[]>([])
const loading = ref(false)
const saving = ref(false)

// Stats
const stats = ref<StatsData | null>(null)

// Filters
const filterCategoryId = ref<number | null>(null)
const filterStatus = ref<number | null>(null)
const filterDateRange = ref<[number, number] | null>(null)

// Detail modal
const showDetail = ref(false)
const detailRecord = ref<CombatMistakeRecord | null>(null)

// Create/Edit modal
const showFormModal = ref(false)
const isEdit = ref(false)
const currentEditId = ref<number | null>(null)

const form = ref({
  categoryId: null as number | null,
  battleDate: null as number | null,
  opponent: '',
  outcome: 0,
  mistakeDescription: '',
  rootCause: '',
  improvementPlan: '',
  status: 0,
  lessonLearned: ''
})

// Category management modal
const showCategoryModal = ref(false)
const catSaving = ref(false)
const catForm = ref({ name: '', color: '#e6a23c', sortOrder: 0 })
const catEditId = ref<number | null>(null)
const catIsEdit = ref(false)

// Status update in detail modal
const statusUpdating = ref(false)

// ---- Computed ----
const categoryOptions = computed(() =>
  categories.value.map(c => ({
    label: c.name,
    value: c.id
  }))
)

const statusOptions = [
  { label: '待改进', value: 0 },
  { label: '已改进', value: 1 },
  { label: '已验证', value: 2 }
]

const presetColors = [
  { label: '金色', value: '#e6a23c' },
  { label: '蓝色', value: '#409eff' },
  { label: '绿色', value: '#67c23a' },
  { label: '红色', value: '#f56c6c' },
  { label: '灰色', value: '#909399' },
  { label: '紫色', value: '#9c27b0' },
  { label: '#FF6B6B', value: '#FF6B6B' },
  { label: '#4ECDC4', value: '#4ECDC4' }
]

const statusLabel = (s: number) => ['待改进', '已改进', '已验证'][s] || '未知'
const statusColor = (s: number) => ['#e6a23c', '#409eff', '#67c23a'][s] || '#909399'
const outcomeLabel = (s: number) => s === 0 ? '战败' : '惨胜'

// ---- Data Fetching ----
const fetchRecords = async () => {
  loading.value = true
  try {
    const params: Record<string, any> = {}
    if (filterCategoryId.value) params.categoryId = filterCategoryId.value
    if (filterStatus.value !== null && filterStatus.value !== undefined) params.status = filterStatus.value
    if (filterDateRange.value) {
      const [start, end] = filterDateRange.value
      params.startDate = new Date(start).toISOString().slice(0, 10)
      params.endDate = new Date(end).toISOString().slice(0, 10)
    }
    records.value = await request.get('/combat-mistake/list', { params })
  } catch { message.error('获取记录失败') }
  finally { loading.value = false }
}

const fetchCategories = async () => {
  try {
    categories.value = await request.get('/mistake-category/list')
  } catch { message.error('获取类别失败') }
}

const fetchStats = async () => {
  try {
    stats.value = await request.get('/combat-mistake/stats')
  } catch { /* ignore */ }
}

// ---- CRUD ----
const openCreateModal = () => {
  isEdit.value = false
  currentEditId.value = null
  form.value = {
    categoryId: null,
    battleDate: Date.now(),
    opponent: '',
    outcome: 0,
    mistakeDescription: '',
    rootCause: '',
    improvementPlan: '',
    status: 0,
    lessonLearned: ''
  }
  showFormModal.value = true
}

const openEditModal = (record: CombatMistakeRecord) => {
  isEdit.value = true
  currentEditId.value = record.id
  form.value = {
    categoryId: record.categoryId,
    battleDate: new Date(record.battleDate).getTime(),
    opponent: record.opponent || '',
    outcome: record.outcome,
    mistakeDescription: record.mistakeDescription,
    rootCause: record.rootCause || '',
    improvementPlan: record.improvementPlan || '',
    status: record.status,
    lessonLearned: record.lessonLearned || ''
  }
  showFormModal.value = true
}

const handleSave = async () => {
  if (!form.value.categoryId) { message.warning('请选择错误类别'); return }
  if (!form.value.battleDate) { message.warning('请选择战斗日期'); return }
  if (!form.value.mistakeDescription.trim()) { message.warning('请输入错误描述'); return }

  saving.value = true
  try {
    const payload = {
      categoryId: form.value.categoryId,
      battleDate: new Date(form.value.battleDate).toISOString().slice(0, 10),
      opponent: form.value.opponent,
      outcome: form.value.outcome,
      mistakeDescription: form.value.mistakeDescription,
      rootCause: form.value.rootCause,
      improvementPlan: form.value.improvementPlan,
      status: form.value.status,
      lessonLearned: form.value.lessonLearned
    }
    if (isEdit.value && currentEditId.value) {
      await request.put(`/combat-mistake/update/${currentEditId.value}`, payload)
      message.success('更新成功')
    } else {
      await request.post('/combat-mistake/create', payload)
      message.success('记录已创建')
    }
    showFormModal.value = false
    await Promise.all([fetchRecords(), fetchStats()])
  } catch { message.error('操作失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try {
    await request.delete(`/combat-mistake/delete/${id}`)
    message.success('已删除')
    if (showDetail.value && detailRecord.value?.id === id) {
      showDetail.value = false
    }
    await Promise.all([fetchRecords(), fetchStats()])
  } catch { message.error('删除失败') }
}

// ---- Detail ----
const openDetail = async (record: CombatMistakeRecord) => {
  detailRecord.value = record
  showDetail.value = true
}

const handleStatusChange = async (newStatus: number) => {
  if (!detailRecord.value) return
  statusUpdating.value = true
  try {
    await request.put(`/combat-mistake/update/${detailRecord.value.id}`, { status: newStatus })
    detailRecord.value.status = newStatus
    message.success('状态已更新')
    await Promise.all([fetchRecords(), fetchStats()])
  } catch { message.error('更新状态失败') }
  finally { statusUpdating.value = false }
}

// ---- Category Management ----
const openEditCategory = (cat: MistakeCategory) => {
  catIsEdit.value = true
  catEditId.value = cat.id
  catForm.value = { name: cat.name, color: cat.color, sortOrder: cat.sortOrder }
}

const handleSaveCategory = async () => {
  if (!catForm.value.name.trim()) { message.warning('请输入类别名称'); return }
  catSaving.value = true
  try {
    if (catIsEdit.value && catEditId.value) {
      await request.put('/mistake-category/update', { id: catEditId.value, ...catForm.value })
      message.success('类别已更新')
    } else {
      await request.post('/mistake-category/create', catForm.value)
      message.success('类别已创建')
    }
    await fetchCategories()
  } catch { message.error('操作失败') }
  finally { catSaving.value = false }
}

const handleDeleteCategory = async (id: number) => {
  try {
    await request.delete(`/mistake-category/delete/${id}`)
    message.success('类别已删除')
    await fetchCategories()
  } catch { message.error('删除失败') }
}

const handleResetFilter = () => {
  filterCategoryId.value = null
  filterStatus.value = null
  filterDateRange.value = null
  fetchRecords()
}

// ---- Lifecycle ----
onMounted(async () => {
  await Promise.all([fetchRecords(), fetchCategories(), fetchStats()])
})
</script>

<template>
  <div class="magic-page">
    <!-- Page Header -->
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">⚔</div>
        <div>
          <div class="magic-page-header__title">战斗复盘</div>
          <div class="magic-page-header__subtitle">记录每一次失败 · 迭代每一次成长</div>
        </div>
      </div>
      <div style="display: flex; gap: 8px">
        <button class="magic-btn" @click="showCategoryModal = true">▣ 管理类别</button>
        <button class="magic-btn magic-btn--primary" @click="openCreateModal">✦ 新增错误</button>
      </div>
    </div>

    <!-- Stats Cards -->
    <div class="mistake-stats" v-if="stats">
      <div class="mistake-stat">
        <span class="mistake-stat__value">{{ stats.totalCount }}</span>
        <span class="mistake-stat__label">总记录</span>
      </div>
      <div class="mistake-stat">
        <span class="mistake-stat__value" style="color: var(--gold)">{{ stats.pendingCount }}</span>
        <span class="mistake-stat__label">待改进</span>
      </div>
      <div class="mistake-stat">
        <span class="mistake-stat__value" style="color: #409eff">{{ stats.improvedCount }}</span>
        <span class="mistake-stat__label">已改进</span>
      </div>
      <div class="mistake-stat">
        <span class="mistake-stat__value" style="color: var(--emerald, #67c23a)">{{ stats.verifiedCount }}</span>
        <span class="mistake-stat__label">已验证</span>
      </div>
      <div class="mistake-stat mistake-stat--accent">
        <span class="mistake-stat__value">{{ stats.improvementRate }}%</span>
        <span class="mistake-stat__label">改进率</span>
      </div>
    </div>

    <!-- Stats Empty -->
    <div v-else class="mistake-stats">
      <div v-for="_i in 5" :key="_i" class="mistake-stat" style="opacity: 0.3">
        <span class="mistake-stat__value">--</span>
        <span class="mistake-stat__label">加载中</span>
      </div>
    </div>

    <!-- Filters -->
    <div class="magic-card" style="padding: 12px 16px; margin-bottom: 16px">
      <div style="display: flex; gap: 12px; align-items: center; flex-wrap: wrap">
        <NSelect
          v-model:value="filterCategoryId"
          :options="categoryOptions"
          placeholder="全部类别"
          clearable
          style="width: 140px"
          size="small"
        />
        <NSelect
          v-model:value="filterStatus"
          :options="statusOptions"
          placeholder="全部状态"
          clearable
          style="width: 130px"
          size="small"
        />
        <NDatePicker
          v-model:value="filterDateRange"
          type="daterange"
          placeholder="日期范围"
          clearable
          style="width: 210px"
          size="small"
        />
        <button class="magic-btn magic-btn--small" @click="fetchRecords">搜索</button>
        <button class="magic-btn magic-btn--small" @click="handleResetFilter">重置</button>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="magic-empty">
      <div class="magic-empty__icon">◈</div>
      <div class="magic-empty__text">加载中...</div>
    </div>

    <!-- Empty -->
    <div v-else-if="records.length === 0" class="magic-card" style="text-align: center; padding: 48px">
      <div class="magic-empty__icon">⚔</div>
      <div class="magic-empty__text">
        还没有战斗错误记录<br/>
        <span style="color: var(--text-muted); font-size: 0.85rem">点击上方「新增错误」开始复盘吧</span>
      </div>
    </div>

    <!-- Card List -->
    <div v-else style="display: flex; flex-direction: column; gap: 12px">
      <div
        v-for="record in records"
        :key="record.id"
        class="mistake-card"
        @click="openDetail(record)"
      >
        <div class="mistake-card__head">
          <div class="mistake-card__tags">
            <span
              class="magic-tag"
              :style="{
                background: record.categoryColor + '22',
                color: record.categoryColor,
                borderColor: record.categoryColor + '44'
              }"
            >{{ record.categoryName }}</span>
            <span
              class="magic-tag"
              :style="{
                background: statusColor(record.status) + '22',
                color: statusColor(record.status),
                borderColor: statusColor(record.status) + '44'
              }"
            >{{ statusLabel(record.status) }}</span>
            <span class="magic-tag magic-tag--red" v-if="record.outcome === 0">战败</span>
            <span class="magic-tag magic-tag--gold" v-else>惨胜</span>
          </div>
          <div class="mistake-card__actions" @click.stop>
            <button class="magic-btn magic-btn--small" @click="openEditModal(record)">编辑</button>
            <NPopconfirm @positive-click="handleDelete(record.id)">
              <template #trigger>
                <button class="magic-btn magic-btn--small magic-btn--danger">删除</button>
              </template>
              确定删除这条记录吗？
            </NPopconfirm>
          </div>
        </div>
        <div class="mistake-card__info">
          <span class="mistake-card__opponent">⚔ {{ record.opponent || '未知对手' }}</span>
          <span class="mistake-card__date">{{ record.battleDate }}</span>
        </div>
        <div class="mistake-card__desc">{{ record.mistakeDescription }}</div>
        <div class="mistake-card__footer">
          <div class="mistake-card__steps">
            <span
              v-for="s in 3"
              :key="s"
              class="mistake-step"
              :class="{
                'mistake-step--done': record.status >= s - 1,
                'mistake-step--active': record.status === s - 1
              }"
            >
              <span class="mistake-step__dot"></span>
              <span class="mistake-step__label">{{ ['待改进', '已改进', '已验证'][s - 1] }}</span>
            </span>
          </div>
          <span class="mistake-card__view">查看详情 →</span>
        </div>
      </div>
    </div>

    <!-- Detail Modal -->
    <NModal v-model:show="showDetail" preset="card" title="⚔ 错误详情" style="max-width: 580px; width: 90vw">
      <template v-if="detailRecord">
        <div style="display: flex; gap: 6px; flex-wrap: wrap; margin-bottom: 16px">
          <span
            class="magic-tag"
            :style="{
              background: detailRecord.categoryColor + '22',
              color: detailRecord.categoryColor,
              borderColor: detailRecord.categoryColor + '44'
            }"
          >{{ detailRecord.categoryName }}</span>
          <span class="magic-tag" :class="detailRecord.outcome === 0 ? 'magic-tag--red' : 'magic-tag--gold'">
            {{ outcomeLabel(detailRecord.outcome) }}
          </span>
        </div>

        <div class="detail-field">
          <div class="detail-field__label">对手</div>
          <div class="detail-field__value">{{ detailRecord.opponent || '未记录' }}</div>
        </div>
        <div class="detail-field">
          <div class="detail-field__label">战斗日期</div>
          <div class="detail-field__value">{{ detailRecord.battleDate }}</div>
        </div>
        <div class="detail-field">
          <div class="detail-field__label">错误描述</div>
          <div class="detail-field__value" style="white-space: pre-wrap">{{ detailRecord.mistakeDescription }}</div>
        </div>
        <div class="detail-field" v-if="detailRecord.rootCause">
          <div class="detail-field__label">根本原因</div>
          <div class="detail-field__value" style="color: var(--text-gold)">{{ detailRecord.rootCause }}</div>
        </div>
        <div class="detail-field" v-if="detailRecord.improvementPlan">
          <div class="detail-field__label">改进方案</div>
          <div class="detail-field__value" style="white-space: pre-wrap; color: var(--emerald, #67c23a)">{{ detailRecord.improvementPlan }}</div>
        </div>
        <div class="detail-field" v-if="detailRecord.lessonLearned">
          <div class="detail-field__label">经验总结</div>
          <div class="detail-field__value" style="white-space: pre-wrap; color: var(--gold)">{{ detailRecord.lessonLearned }}</div>
        </div>

        <!-- Status update -->
        <div style="margin-top: 20px; padding-top: 16px; border-top: 1px solid var(--border-subtle)">
          <div class="detail-field__label" style="margin-bottom: 10px">改进状态</div>
          <div style="display: flex; gap: 8px">
            <button
              v-for="opt in statusOptions"
              :key="opt.value"
              class="magic-btn magic-btn--small"
              :class="{ 'magic-btn--primary': detailRecord.status === opt.value }"
              :disabled="statusUpdating"
              :style="detailRecord.status === opt.value ? { background: statusColor(opt.value), borderColor: statusColor(opt.value) } : {}"
              @click="handleStatusChange(opt.value)"
            >{{ opt.label }}</button>
          </div>
        </div>
      </template>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px">
          <button class="magic-btn magic-btn--small" @click="showDetail = false">关闭</button>
        </div>
      </template>
    </NModal>

    <!-- Create/Edit Modal -->
    <NModal v-model:show="showFormModal" preset="card" :title="isEdit ? '⚔ 编辑错误' : '⚔ 新增错误'" style="max-width: 560px; width: 90vw">
      <NSpin :show="saving">
        <NForm :model="form" label-placement="left" label-width="90">
          <NFormItem label="错误类别" required>
            <NSelect
              v-model:value="form.categoryId"
              :options="categoryOptions"
              placeholder="选择错误类别"
              style="width: 100%"
            />
          </NFormItem>
          <NFormItem label="战斗日期" required>
            <NDatePicker v-model:value="form.battleDate" type="date" style="width: 100%" />
          </NFormItem>
          <NFormItem label="对手">
            <NInput v-model:value="form.opponent" placeholder="如：紫名双晕流" />
          </NFormItem>
          <NFormItem label="战斗结果">
            <NRadioGroup v-model:value="form.outcome">
              <NRadio :value="0">战败</NRadio>
              <NRadio :value="1">惨胜</NRadio>
            </NRadioGroup>
          </NFormItem>
          <NFormItem label="错误描述" required>
            <NInput
              v-model:value="form.mistakeDescription"
              type="textarea"
              :rows="3"
              placeholder="详细描述当时的错误操作..."
            />
          </NFormItem>
          <NFormItem label="根本原因">
            <NInput v-model:value="form.rootCause" placeholder="为什么会犯这个错？" />
          </NFormItem>
          <NFormItem label="改进方案">
            <NInput
              v-model:value="form.improvementPlan"
              type="textarea"
              :rows="3"
              placeholder="下次应该怎么做？"
            />
          </NFormItem>
          <NFormItem label="当前状态">
            <NSelect v-model:value="form.status" :options="statusOptions" style="width: 100%" />
          </NFormItem>
          <NFormItem label="经验总结">
            <NInput
              v-model:value="form.lessonLearned"
              type="textarea"
              :rows="2"
              placeholder="从这次错误中学到了什么？"
            />
          </NFormItem>
        </NForm>
      </NSpin>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
          <button class="magic-btn magic-btn--small" @click="showFormModal = false">取消</button>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="handleSave" :disabled="saving">保存</button>
        </div>
      </template>
    </NModal>

    <!-- Category Management Modal -->
    <NModal v-model:show="showCategoryModal" preset="card" title="▣ 管理错误类别" style="max-width: 500px; width: 90vw">
      <div style="margin-bottom: 16px">
        <div style="display: flex; gap: 8px; align-items: flex-end; flex-wrap: wrap">
          <div style="flex: 1; min-width: 120px">
            <div style="font-size: 0.75rem; color: var(--text-muted); margin-bottom: 4px">名称</div>
            <NInput v-model:value="catForm.name" placeholder="类别名称" size="small" />
          </div>
          <div style="width: 100px">
            <div style="font-size: 0.75rem; color: var(--text-muted); margin-bottom: 4px">颜色</div>
            <NSelect v-model:value="catForm.color" :options="presetColors" size="small" />
          </div>
          <div style="width: 80px">
            <div style="font-size: 0.75rem; color: var(--text-muted); margin-bottom: 4px">排序</div>
            <NInputNumber v-model:value="catForm.sortOrder" :min="0" style="width: 80px" size="small" />
          </div>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="handleSaveCategory" :disabled="catSaving" style="margin-bottom: 0">
            {{ catIsEdit ? '更新' : '添加' }}
          </button>
        </div>
      </div>

      <div v-if="categories.length === 0" style="text-align: center; padding: 24px; color: var(--text-muted)">
        还没有类别，请添加
      </div>
      <div v-else style="display: flex; flex-direction: column; gap: 8px">
        <div
          v-for="cat in categories"
          :key="cat.id"
          class="category-item"
        >
          <div style="display: flex; align-items: center; gap: 8px; flex: 1">
            <span
              style="display: inline-block; width: 12px; height: 12px; border-radius: 50%;"
              :style="{ background: cat.color }"
            ></span>
            <span>{{ cat.name }}</span>
            <span style="color: var(--text-muted); font-size: 0.75rem">(排序: {{ cat.sortOrder }})</span>
          </div>
          <div style="display: flex; gap: 4px">
            <button class="magic-btn magic-btn--small" @click="openEditCategory(cat)">编辑</button>
            <NPopconfirm @positive-click="handleDeleteCategory(cat.id)">
              <template #trigger>
                <button class="magic-btn magic-btn--small magic-btn--danger">删除</button>
              </template>
              确定删除类别「{{ cat.name }}」吗？
            </NPopconfirm>
          </div>
        </div>
      </div>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px">
          <button class="magic-btn magic-btn--small" @click="showCategoryModal = false">关闭</button>
        </div>
      </template>
    </NModal>
  </div>
</template>

<style scoped>
/* ---- Stats ---- */
.mistake-stats {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 12px;
  margin-bottom: 16px;
}

.mistake-stat {
  background: var(--bg-card);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  padding: 14px 16px;
  text-align: center;
  transition: all 0.3s;
}

.mistake-stat:hover {
  border-color: var(--border-gold-dim);
}

.mistake-stat--accent {
  border-color: rgba(201, 168, 76, 0.2);
  background: rgba(201, 168, 76, 0.04);
}

.mistake-stat__value {
  display: block;
  font-family: var(--font-display);
  font-size: 1.4rem;
  font-weight: 700;
  color: var(--text-gold-bright);
  margin-bottom: 2px;
}

.mistake-stat__label {
  font-family: var(--font-display);
  font-size: 0.65rem;
  color: var(--text-muted);
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

/* ---- Card ---- */
.mistake-card {
  background: var(--bg-card);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-lg);
  padding: 16px 20px;
  cursor: pointer;
  transition: all 0.3s;
}

.mistake-card:hover {
  border-color: var(--border-gold-glow);
  box-shadow: var(--shadow-glow);
}

.mistake-card__head {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
  margin-bottom: 8px;
}

.mistake-card__tags {
  display: flex;
  gap: 6px;
  flex-wrap: wrap;
}

.mistake-card__actions {
  display: flex;
  gap: 4px;
  flex-shrink: 0;
}

.mistake-card__info {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 8px;
}

.mistake-card__opponent {
  font-family: var(--font-display);
  font-size: 0.95rem;
  font-weight: 600;
  color: var(--text-primary);
}

.mistake-card__date {
  font-size: 0.8rem;
  color: var(--text-muted);
}

.mistake-card__desc {
  font-size: 0.85rem;
  color: var(--text-secondary);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  margin-bottom: 10px;
}

.mistake-card__footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.mistake-card__steps {
  display: flex;
  align-items: center;
  gap: 0;
}

.mistake-step {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 0.7rem;
  color: var(--text-muted);
}

.mistake-step + .mistake-step::before {
  content: '——';
  color: var(--border-subtle);
  margin: 0 4px;
  font-size: 0.6rem;
}

.mistake-step__dot {
  display: inline-block;
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: var(--border-subtle);
  transition: all 0.3s;
}

.mistake-step--done .mistake-step__dot {
  background: #67c23a;
  box-shadow: 0 0 6px rgba(103, 194, 58, 0.4);
}

.mistake-step--active .mistake-step__dot {
  background: #e6a23c;
  box-shadow: 0 0 6px rgba(230, 162, 60, 0.4);
  animation: pulse 1.5s ease-in-out infinite;
}

.mistake-step--done .mistake-step__label {
  color: #67c23a;
}

.mistake-step--active .mistake-step__label {
  color: #e6a23c;
}

@keyframes pulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.3); }
}

.mistake-card__view {
  font-size: 0.75rem;
  color: var(--gold);
  flex-shrink: 0;
}

/* ---- Detail Fields ---- */
.detail-field {
  margin-bottom: 12px;
}

.detail-field__label {
  font-family: var(--font-display);
  font-size: 0.7rem;
  font-weight: 600;
  color: var(--text-muted);
  text-transform: uppercase;
  letter-spacing: 0.06em;
  margin-bottom: 4px;
}

.detail-field__value {
  font-size: 0.9rem;
  color: var(--text-primary);
  line-height: 1.5;
}

/* ---- Category Item ---- */
.category-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 12px;
  background: rgba(255, 255, 255, 0.02);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  transition: all 0.2s;
}

.category-item:hover {
  border-color: var(--border-gold-dim);
}

/* ---- Responsive ---- */
@media (max-width: 768px) {
  .mistake-stats {
    grid-template-columns: repeat(3, 1fr);
  }
}
</style>
