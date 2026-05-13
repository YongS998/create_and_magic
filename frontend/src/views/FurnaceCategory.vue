<script setup lang="ts">
import { ref, onMounted, h } from 'vue'
import { useMessage, NButton, NSpace, NPopconfirm, NDataTable, NModal, NForm, NFormItem, NInput, NInputNumber, NSpin } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface FurnaceCategory {
  id: number; name: string; sortOrder: number; createdAt: string
}

const categories = ref<FurnaceCategory[]>([])
const loading = ref(false)
const showModal = ref(false)
const isEdit = ref(false)
const saving = ref(false)
const currentEditId = ref<number | null>(null)

const form = ref({ name: '', sortOrder: 0 })

const columns = [
  { title: '排序', key: 'sortOrder', width: 80 },
  { title: '分类名称', key: 'name' },
  { title: '创建时间', key: 'createdAt', width: 180 },
  {
    title: '操作', key: 'actions', width: 150,
    render: (row: FurnaceCategory) => {
      return h(NSpace, { size: 'small' }, () => [
        h(NButton, { size: 'small', onClick: () => openEditModal(row) }, () => '编辑'),
        h(NPopconfirm, { onPositiveClick: () => handleDelete(row.id) }, {
          trigger: () => h(NButton, { size: 'small', type: 'error' }, () => '删除'),
          default: () => '确定删除该分类吗？'
        })
      ])
    }
  }
]

const fetchCategories = async () => {
  loading.value = true
  try { categories.value = await request.get('/furnace-category/list') }
  catch { message.error('获取分类列表失败') }
  finally { loading.value = false }
}

const openCreateModal = () => { isEdit.value = false; currentEditId.value = null; form.value = { name: '', sortOrder: 0 }; showModal.value = true }
const openEditModal = (row: FurnaceCategory) => { isEdit.value = true; currentEditId.value = row.id; form.value = { name: row.name, sortOrder: row.sortOrder }; showModal.value = true }

const handleSave = async () => {
  if (!form.value.name.trim()) { message.warning('请输入分类名称'); return }
  saving.value = true
  try {
    if (isEdit.value) {
      await request.put('/furnace-category/update', { id: currentEditId.value, ...form.value })
      message.success('分类已更新')
    } else {
      await request.post('/furnace-category/create', form.value)
      message.success('新分类已创建')
    }
    showModal.value = false; await fetchCategories()
  } catch { message.error('操作失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try { await request.delete(`/furnace-category/delete/${id}`); message.success('已删除'); await fetchCategories() }
  catch { message.error('删除失败') }
}

onMounted(() => { fetchCategories() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">▣</div>
        <div>
          <div class="magic-page-header__title">熔炉分类</div>
          <div class="magic-page-header__subtitle">管理熔炉的类别</div>
        </div>
      </div>
      <button class="magic-btn magic-btn--primary" @click="openCreateModal">✦ 新增分类</button>
    </div>

    <div class="magic-card">
      <NSpin :show="loading">
        <NDataTable :columns="columns" :data="categories" :pagination="false" :bordered="false" />
      </NSpin>
    </div>

    <NModal v-model:show="showModal" preset="card" :title="isEdit ? '▣ 编辑分类' : '▣ 新增分类'" style="max-width: 400px; width: 90vw">
      <NForm :model="form" label-placement="left" label-width="80">
        <NFormItem label="分类名称">
          <NInput v-model:value="form.name" placeholder="如：魔法熔炉" />
        </NFormItem>
        <NFormItem label="排序权重">
          <NInputNumber v-model:value="form.sortOrder" :min="0" style="width: 100%" placeholder="数字越小越靠前" />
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
