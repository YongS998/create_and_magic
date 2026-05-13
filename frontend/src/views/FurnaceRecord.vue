<script setup lang="ts">
import { ref, onMounted, h } from 'vue'
import { useMessage, NButton, NSpace, NPopconfirm, NDataTable, NModal, NForm, NFormItem, NInput, NInputNumber, NSelect, NSpin, NEmpty, NTag } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface FurnaceRecord {
  id: number; categoryId: number; categoryName: string; smeltMaterial: string
  fuelName: string; fuelCount: number; remark: string; createdAt: string
}
interface CategoryGroup { categoryId: number; categoryName: string; records: FurnaceRecord[] }

const groups = ref<CategoryGroup[]>([])
const categories = ref<{ label: string; value: number }[]>([])
const loading = ref(false)
const showModal = ref(false)
const isEdit = ref(false)
const saving = ref(false)
const currentEditId = ref<number | null>(null)

const form = ref({ categoryId: null as number | null, smeltMaterial: '', fuelName: '', fuelCount: 0, remark: '' })

const columns = [
  { title: '熔炼材料', key: 'smeltMaterial', width: 120 },
  { title: '燃料名称', key: 'fuelName', width: 120 },
  {
    title: '所需燃料数量', key: 'fuelCount', width: 130,
    render: (row: FurnaceRecord) => h(NTag, { type: 'info', size: 'small' }, { default: () => `${row.fuelCount}` })
  },
  { title: '备注', key: 'remark', ellipsis: { tooltip: true } },
  {
    title: '操作', key: 'actions', width: 150,
    render: (row: FurnaceRecord) => {
      return h(NSpace, { size: 'small' }, () => [
        h(NButton, { size: 'small', onClick: () => openEditModal(row) }, () => '编辑'),
        h(NPopconfirm, { onPositiveClick: () => handleDelete(row.id) }, {
          trigger: () => h(NButton, { size: 'small', type: 'error' }, () => '删除'),
          default: () => '确定删除该记录吗？'
        })
      ])
    }
  }
]

const fetchCategories = async () => {
  try {
    const res: any = await request.get('/furnace-category/list')
    categories.value = res.map((c: any) => ({ label: c.name, value: c.id }))
  } catch { /* ignore */ }
}

const fetchGroupedRecords = async () => {
  loading.value = true
  try { groups.value = await request.get('/furnace-record/grouped') }
  catch { message.error('获取熔炉记录失败') }
  finally { loading.value = false }
}

const openCreateModal = () => {
  if (categories.value.length === 0) { message.warning('请先创建熔炉分类'); return }
  isEdit.value = false; currentEditId.value = null
  form.value = { categoryId: categories.value[0]?.value ?? null, smeltMaterial: '', fuelName: '', fuelCount: 0, remark: '' }
  showModal.value = true
}

const openEditModal = (row: FurnaceRecord) => {
  isEdit.value = true; currentEditId.value = row.id
  form.value = { categoryId: row.categoryId, smeltMaterial: row.smeltMaterial, fuelName: row.fuelName, fuelCount: row.fuelCount, remark: row.remark || '' }
  showModal.value = true
}

const handleSave = async () => {
  if (!form.value.categoryId) { message.warning('请选择熔炉分类'); return }
  if (!form.value.smeltMaterial.trim()) { message.warning('请输入熔炼材料名称'); return }
  if (!form.value.fuelName.trim()) { message.warning('请输入燃料名称'); return }
  saving.value = true
  try {
    if (isEdit.value) {
      await request.put('/furnace-record/update', { id: currentEditId.value, ...form.value })
      message.success('记录已更新')
    } else {
      await request.post('/furnace-record/create', form.value)
      message.success('记录已添加')
    }
    showModal.value = false; await fetchGroupedRecords()
  } catch { message.error('操作失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try { await request.delete(`/furnace-record/delete/${id}`); message.success('已删除'); await fetchGroupedRecords() }
  catch { message.error('删除失败') }
}

onMounted(async () => { await fetchCategories(); await fetchGroupedRecords() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">▤</div>
        <div>
          <div class="magic-page-header__title">熔炉时间</div>
          <div class="magic-page-header__subtitle">管理熔炉的熔炼配方</div>
        </div>
      </div>
      <button class="magic-btn magic-btn--primary" @click="openCreateModal">✦ 添加记录</button>
    </div>

    <NSpin :show="loading">
      <div v-if="groups.length === 0" class="magic-card" style="text-align: center; padding: 48px">
        <div class="magic-empty__icon">▤</div>
        <div class="magic-empty__text">暂无熔炉分类，请先创建分类</div>
      </div>
      <div v-else style="display: flex; flex-direction: column; gap: 16px">
        <div v-for="group in groups" :key="group.categoryId" class="magic-card">
          <div class="magic-card__header">
            <div class="magic-card__title">{{ group.categoryName }}</div>
            <span class="magic-tag magic-tag--gold">{{ group.records.length }} 条</span>
          </div>
          <div v-if="group.records.length > 0">
            <NDataTable :columns="columns" :data="group.records" :pagination="false" :bordered="false" size="small" />
          </div>
          <NEmpty v-else description="暂无记录" />
        </div>
      </div>
    </NSpin>

    <NModal v-model:show="showModal" preset="card" :title="isEdit ? '▤ 编辑记录' : '▤ 添加记录'" style="max-width: 450px; width: 90vw">
      <NForm :model="form" label-placement="left" label-width="100">
        <NFormItem label="熔炉分类">
          <NSelect v-model:value="form.categoryId" :options="categories" placeholder="请选择分类" style="width: 100%" />
        </NFormItem>
        <NFormItem label="熔炼材料">
          <NInput v-model:value="form.smeltMaterial" placeholder="如：铁矿、金矿" />
        </NFormItem>
        <NFormItem label="燃料名称">
          <NInput v-model:value="form.fuelName" placeholder="如：木材" />
        </NFormItem>
        <NFormItem label="所需燃料数量">
          <NInputNumber v-model:value="form.fuelCount" :min="0" style="width: 100%" placeholder="一组所需数量" />
        </NFormItem>
        <NFormItem label="备注">
          <NInput v-model:value="form.remark" placeholder="可选" />
        </NFormItem>
      </NForm>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
          <button class="magic-btn magic-btn--small" @click="showModal = false">取消</button>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="handleSave" :disabled="saving">保存</button>
        </div>
      </template>
    </NModal>
  </div>
</template>
