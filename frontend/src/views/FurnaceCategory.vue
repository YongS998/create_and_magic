<script setup lang="ts">
import { ref, onMounted, h } from 'vue'
import { NCard, NButton, NSpace, NModal, NForm, NFormItem, NInput, NInputNumber, NDataTable, NPopconfirm, NSpin } from 'naive-ui'
import { useMessage } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface FurnaceCategory {
  id: number
  name: string
  sortOrder: number
  createdAt: string
}

const categories = ref<FurnaceCategory[]>([])
const loading = ref(false)
const showModal = ref(false)
const isEdit = ref(false)
const saving = ref(false)
const currentEditId = ref<number | null>(null)

const form = ref({
  name: '',
  sortOrder: 0
})

const columns = [
  {
    title: '排序',
    key: 'sortOrder',
    width: 80
  },
  {
    title: '分类名称',
    key: 'name'
  },
  {
    title: '创建时间',
    key: 'createdAt',
    width: 180
  },
  {
    title: '操作',
    key: 'actions',
    width: 150,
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
  try {
    const response = await request.get('/furnace-category/list')
    categories.value = response
  } catch (error) {
    message.error('获取分类列表失败')
  } finally {
    loading.value = false
  }
}

const openCreateModal = () => {
  isEdit.value = false
  currentEditId.value = null
  form.value = { name: '', sortOrder: 0 }
  showModal.value = true
}

const openEditModal = (row: FurnaceCategory) => {
  isEdit.value = true
  currentEditId.value = row.id
  form.value = { name: row.name, sortOrder: row.sortOrder }
  showModal.value = true
}

const handleSave = async () => {
  if (!form.value.name.trim()) {
    message.warning('请输入分类名称')
    return
  }
  saving.value = true
  try {
    if (isEdit.value) {
      await request.put('/furnace-category/update', {
        id: currentEditId.value,
        ...form.value
      })
      message.success('更新成功')
    } else {
      await request.post('/furnace-category/create', form.value)
      message.success('创建成功')
    }
    showModal.value = false
    await fetchCategories()
  } catch (error) {
    message.error(isEdit.value ? '更新失败' : '创建失败')
  } finally {
    saving.value = false
  }
}

const handleDelete = async (id: number) => {
  try {
    await request.delete(`/furnace-category/delete/${id}`)
    message.success('删除成功')
    await fetchCategories()
  } catch (error) {
    message.error('删除失败')
  }
}

onMounted(() => {
  fetchCategories()
})
</script>

<template>
  <div style="max-width: 800px; margin: 0 auto">
    <NCard title="熔炉分类管理" :bordered="false">
      <template #header-extra>
        <NButton type="primary" @click="openCreateModal">新增分类</NButton>
      </template>
      <NSpin :show="loading">
        <NDataTable
          :columns="columns"
          :data="categories"
          :pagination="false"
          :bordered="false"
        />
      </NSpin>
    </NCard>

    <NModal v-model:show="showModal" preset="card" :title="isEdit ? '编辑分类' : '新增分类'" style="width: 400px">
      <NForm :model="form" label-placement="left" label-width="80">
        <NFormItem label="分类名称">
          <NInput v-model:value="form.name" placeholder="如：魔法熔炉" />
        </NFormItem>
        <NFormItem label="排序权重">
          <NInputNumber v-model:value="form.sortOrder" :min="0" style="width: 100%" placeholder="数字越小越靠前" />
        </NFormItem>
      </NForm>
      <template #footer>
        <NSpace justify="end">
          <NButton @click="showModal = false">取消</NButton>
          <NButton type="primary" @click="handleSave" :loading="saving">保存</NButton>
        </NSpace>
      </template>
    </NModal>
  </div>
</template>

<style scoped>
</style>
