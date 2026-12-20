<script setup lang="ts">
import { ref, computed, onMounted, h } from 'vue'
import { useMessage, NButton, NSpace, NPopconfirm, NDataTable, NModal, NForm, NFormItem, NInput, NDatePicker, NSelect, NEmpty } from 'naive-ui'
import type { DataTableColumns } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface Character {
  id: number; userId: number; name: string; createdAt: string; updatedAt: string
}
interface Period {
  id: number; characterId: number; startDate: string; endDate: string | null
}
interface EditRow {
  id: number | null; start: number | null; end: number | null
}

const toDateParam = (ts: number | null): string => {
  if (!ts) return ''
  const d = new Date(ts)
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`
}
const toTimestamp = (s: string | null): number | null => {
  if (!s) return null
  const [y, m, d] = s.split('-').map(Number)
  return new Date(y, m - 1, d).getTime()
}
const todayParam = () => toDateParam(Date.now())

const records = ref<Character[]>([])
const periods = ref<Period[]>([])
const loading = ref(false)
const saving = ref(false)
const modalVisible = ref(false)
const isEdit = ref(false)
const form = ref({ id: null as number | null, name: '' })

// ---------------- 派遣期 ----------------

const periodsOf = (characterId: number) =>
  periods.value.filter(p => p.characterId === characterId).sort((a, b) => a.startDate.localeCompare(b.startDate))

const isDispatched = (characterId: number) => {
  const today = todayParam()
  return periodsOf(characterId).some(p => p.startDate <= today && today <= (p.endDate || '9999-12-31'))
}

const dispatchedCount = computed(() => records.value.filter(c => isDispatched(c.id)).length)
const periodLabel = (p: Period) => `${p.startDate} ~ ${p.endDate || '至今'}`

const columns: DataTableColumns<Character> = [
  { title: 'ID', key: 'id', width: 60 },
  { title: '角色名', key: 'name', width: 140 },
  {
    title: '状态',
    key: 'status',
    width: 90,
    render: (row) => h('span', {
      class: isDispatched(row.id) ? 'char-status char-status--on' : 'char-status char-status--off'
    }, isDispatched(row.id) ? '派遣中' : '未派遣')
  },
  {
    title: '派遣期',
    key: 'periods',
    render: (row) => {
      const list = periodsOf(row.id)
      if (!list.length) return h('span', { class: 'char-period-empty' }, '未填（不计入传说率）')
      return h('div', { class: 'char-period-list' },
        list.map(p => h('span', { class: 'char-period-tag' }, periodLabel(p))))
    }
  },
  { title: '创建时间', key: 'createdAt', width: 170 },
  {
    title: '操作',
    key: 'actions',
    width: 210,
    render: (row) => {
      return h(NSpace, { size: 'small' }, () => [
        h(NButton, { size: 'small', onClick: () => openPeriodModal(row) }, () => '派遣期'),
        h(NButton, { size: 'small', onClick: () => openEdit(row) }, () => '编辑'),
        h(NPopconfirm, { onPositiveClick: () => handleDelete(row.id) }, {
          trigger: () => h(NButton, { size: 'small', type: 'error', quaternary: true }, () => '删除'),
          default: () => '确定删除该角色？（历史派遣期也会一起删掉）'
        })
      ])
    }
  }
]

// 单个角色的派遣期编辑
const periodModalVisible = ref(false)
const periodCharacter = ref<Character | null>(null)
const editRows = ref<EditRow[]>([])
const removedIds = ref<number[]>([])

const openPeriodModal = (row: Character) => {
  periodCharacter.value = row
  editRows.value = periodsOf(row.id).map(p => ({ id: p.id, start: toTimestamp(p.startDate), end: toTimestamp(p.endDate) }))
  removedIds.value = []
  periodModalVisible.value = true
}

const addPeriodRow = () => {
  editRows.value.push({ id: null, start: Date.now(), end: null })
}

const removePeriodRow = (index: number) => {
  const row = editRows.value[index]
  if (row.id) removedIds.value.push(row.id)
  editRows.value.splice(index, 1)
}

const savePeriods = async () => {
  if (!periodCharacter.value) return
  for (const row of editRows.value) {
    if (!row.start) { message.warning('派遣开始日期不能为空'); return }
    if (row.end && row.start > row.end) { message.warning('结束日期不能早于开始日期'); return }
  }
  saving.value = true
  try {
    for (const row of editRows.value) {
      const payload = { characterId: periodCharacter.value.id, startDate: toDateParam(row.start), endDate: toDateParam(row.end) || null }
      if (row.id) {
        await request.put(`/character/dispatch-period/${row.id}`, payload)
      } else {
        await request.post('/character/dispatch-period', payload)
      }
    }
    for (const id of removedIds.value) {
      await request.delete(`/character/dispatch-period/${id}`)
    }
    message.success('派遣期已保存')
    periodModalVisible.value = false
    await fetchPeriods()
  } catch (error: any) {
    message.error(error?.response?.data?.message || error?.message || '保存失败（检查是否有重叠的派遣期）')
  } finally { saving.value = false }
}

// 批量设置派遣期
const batchVisible = ref(false)
const batchCharacterIds = ref<number[]>([])
const batchStart = ref<number | null>(Date.now())
const batchEnd = ref<number | null>(null)
const characterOptions = computed(() => records.value.map(c => ({
  label: c.name + (periodsOf(c.id).length ? '（已有派遣期）' : ''),
  value: c.id
})))

const openBatchModal = () => {
  batchCharacterIds.value = records.value.filter(c => !periodsOf(c.id).length).map(c => c.id)
  batchStart.value = Date.now()
  batchEnd.value = null
  batchVisible.value = true
}

const selectAllBatch = () => { batchCharacterIds.value = records.value.map(c => c.id) }
const clearBatch = () => { batchCharacterIds.value = [] }

const submitBatch = async () => {
  if (!batchCharacterIds.value.length) { message.warning('请先选择角色'); return }
  if (!batchStart.value) { message.warning('请选择派遣开始日期'); return }
  saving.value = true
  try {
    const res = await request.post('/character/dispatch-period/batch', {
      characterIds: batchCharacterIds.value,
      startDate: toDateParam(batchStart.value),
      endDate: toDateParam(batchEnd.value) || null
    })
    const skipped: string[] = res.skipped || []
    message.success(`已为 ${res.created} 个角色设置派遣期${skipped.length ? `，跳过 ${skipped.length} 个（已有重叠派遣期）` : ''}`)
    batchVisible.value = false
    await fetchPeriods()
  } catch (error: any) {
    message.error(error?.response?.data?.message || error?.message || '批量设置失败')
  } finally { saving.value = false }
}

// ---------------- 角色 CRUD ----------------

const fetchList = async () => {
  loading.value = true
  try { records.value = await request.get('/character/list') }
  catch { message.error('获取角色列表失败') }
  finally { loading.value = false }
}

const fetchPeriods = async () => {
  try { periods.value = await request.get('/character/dispatch-periods') }
  catch { /* ignore */ }
}

const openCreate = () => { isEdit.value = false; form.value = { id: null, name: '' }; modalVisible.value = true }
const openEdit = (row: Character) => { isEdit.value = true; form.value = { id: row.id, name: row.name }; modalVisible.value = true }

const handleSubmit = async () => {
  if (!form.value.name.trim()) { message.warning('请输入角色名'); return }
  saving.value = true
  try {
    if (isEdit.value) {
      await request.put('/character/update', { id: form.value.id, name: form.value.name.trim() })
      message.success('角色已更新')
    } else {
      await request.post('/character/create', { name: form.value.name.trim() })
      message.success('新角色已加入冒险')
    }
    modalVisible.value = false; await fetchList(); await fetchPeriods()
  } catch (error: any) { message.error(error?.message || '操作失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try { await request.delete(`/character/delete/${id}`); message.success('角色已删除'); await fetchList(); await fetchPeriods() }
  catch { message.error('删除失败') }
}

onMounted(async () => { await fetchList(); await fetchPeriods() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">♢</div>
        <div>
          <div class="magic-page-header__title">角色管理</div>
          <div class="magic-page-header__subtitle">管理你的冒险者名单 · {{ dispatchedCount }} / {{ records.length }} 个派遣中</div>
        </div>
      </div>
      <div style="display: flex; gap: 8px">
        <button class="magic-btn magic-btn--small" @click="openBatchModal">◇ 批量设置派遣期</button>
        <button class="magic-btn magic-btn--primary" @click="openCreate">✦ 新增角色</button>
      </div>
    </div>

    <div class="magic-card">
      <div class="dispatch-tip">
        派遣期 = 这个角色"从哪天开始在派遣"。只有处在派遣期内的角色才会出现在传说任务的录入下拉里，并计入传说率的角色天。
        停用 → 填结束日期；重新启用 → 再新增一段（不要改旧段，否则历史月份的传说率会变）。
      </div>
      <div v-if="records.length === 0 && !loading" class="magic-empty" style="padding: 32px">
        <div class="magic-empty__icon">♢</div>
        <div class="magic-empty__text">还没有角色，点击上方按钮创建</div>
      </div>
      <NDataTable v-else :columns="columns" :data="records" :loading="loading" :bordered="false" size="small" :pagination="false" />
    </div>

    <!-- 角色新增/编辑 -->
    <NModal v-model:show="modalVisible" preset="card" :title="isEdit ? '♢ 编辑角色' : '♢ 新增角色'" style="max-width: 400px; width: 90vw">
      <NForm :model="form" label-placement="left" label-width="80">
        <NFormItem label="角色名" required>
          <NInput v-model:value="form.name" placeholder="如：终有结果6" />
        </NFormItem>
      </NForm>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
          <button class="magic-btn magic-btn--small" @click="modalVisible = false">取消</button>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="handleSubmit" :disabled="saving">
            {{ isEdit ? '保存' : '创建' }}
          </button>
        </div>
      </template>
    </NModal>

    <!-- 派遣期编辑 -->
    <NModal v-model:show="periodModalVisible" preset="card" :title="`◇ ${periodCharacter?.name || ''} 的派遣期`" style="max-width: 560px; width: 92vw">
      <div class="period-modal-tip">一个角色可以有多段派遣期。结束日期留空 = 仍在派遣中。</div>
      <NEmpty v-if="editRows.length === 0" description="还没有派遣期，点下面的按钮添加" style="padding: 12px 0" />
      <div v-else class="period-rows">
        <div v-for="(row, index) in editRows" :key="index" class="period-row">
          <NDatePicker v-model:value="row.start" type="date" placeholder="开始日期" style="width: 160px" />
          <span class="period-row__sep">→</span>
          <NDatePicker v-model:value="row.end" type="date" placeholder="至今" clearable style="width: 160px" />
          <button class="magic-btn magic-btn--small magic-btn--danger" @click="removePeriodRow(index)">删除</button>
        </div>
      </div>
      <div style="margin-top: 12px">
        <button class="magic-btn magic-btn--small" @click="addPeriodRow">＋ 添加一段</button>
      </div>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
          <button class="magic-btn magic-btn--small" @click="periodModalVisible = false">取消</button>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="savePeriods" :disabled="saving">保存</button>
        </div>
      </template>
    </NModal>

    <!-- 批量设置派遣期 -->
    <NModal v-model:show="batchVisible" preset="card" title="◇ 批量设置派遣期" style="max-width: 560px; width: 92vw">
      <NForm label-placement="top">
        <NFormItem label="选择角色">
          <div style="width: 100%">
            <NSelect v-model:value="batchCharacterIds" multiple filterable :options="characterOptions" placeholder="选择要设置的角色" />
            <div style="margin-top: 8px; display: flex; gap: 8px">
              <button class="magic-btn magic-btn--small" @click="selectAllBatch">全选</button>
              <button class="magic-btn magic-btn--small" @click="clearBatch">清空</button>
            </div>
          </div>
        </NFormItem>
        <NFormItem label="派遣开始日期">
          <NDatePicker v-model:value="batchStart" type="date" style="width: 100%" />
        </NFormItem>
        <NFormItem label="派遣结束日期（留空 = 至今仍在派遣）">
          <NDatePicker v-model:value="batchEnd" type="date" clearable style="width: 100%" />
        </NFormItem>
      </NForm>
      <div class="period-modal-tip">已存在重叠派遣期的角色会自动跳过，不会重复计算。</div>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
          <button class="magic-btn magic-btn--small" @click="batchVisible = false">取消</button>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="submitBatch" :disabled="saving">批量设置</button>
        </div>
      </template>
    </NModal>
  </div>
</template>

<style scoped>
.dispatch-tip {
  font-size: 0.75rem;
  line-height: 1.6;
  color: var(--text-muted);
  padding: 10px 12px;
  margin-bottom: 14px;
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  background: rgba(255, 255, 255, 0.02);
}

.char-status {
  font-size: 0.72rem;
  padding: 2px 8px;
  border-radius: 999px;
  border: 1px solid;
}

.char-status--on {
  color: var(--emerald-light);
  border-color: rgba(80, 168, 120, 0.4);
  background: rgba(80, 168, 120, 0.08);
}

.char-status--off {
  color: var(--text-muted);
  border-color: var(--border-subtle);
}

.char-period-list {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.char-period-tag {
  font-size: 0.72rem;
  padding: 2px 8px;
  border-radius: var(--radius-sm);
  border: 1px solid rgba(201, 168, 76, 0.28);
  background: rgba(201, 168, 76, 0.06);
  color: var(--text-secondary);
}

.char-period-empty {
  font-size: 0.72rem;
  color: var(--text-muted);
}

.period-modal-tip {
  font-size: 0.75rem;
  color: var(--text-muted);
  margin-bottom: 12px;
}

.period-rows {
  display: flex;
  flex-direction: column;
  gap: 10px;
  max-height: 46vh;
  overflow-y: auto;
}

.period-row {
  display: flex;
  align-items: center;
  gap: 8px;
}

.period-row__sep {
  color: var(--text-muted);
}
</style>
