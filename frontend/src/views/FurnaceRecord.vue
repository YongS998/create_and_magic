<script setup lang="ts">
import { ref, onMounted, h } from 'vue'
import { NCard, NButton, NSpace, NModal, NForm, NFormItem, NInput, NInputNumber, NSelect, NDataTable, NPopconfirm, NSpin, NEmpty, NTag } from 'naive-ui'
import { useMessage } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface FurnaceRecord {
  id: number
  categoryId: number
  categoryName: string
  smeltMaterial: string
  fuelName: string
  fuelCount: number
  remark: string
  createdAt: string
}

interface CategoryGroup {
  categoryId: number
  categoryName: string
  records: FurnaceRecord[]
}

const groups = ref<CategoryGroup[]>([])
const categories = ref<{ label: string; value: number }[]>([])
const loading = ref(false)
const showModal = ref(false)
const isEdit = ref(false)
const saving = ref(false)
const currentEditId = ref<number | null>(null)

const form = ref({
  categoryId: null as number | null,
  smeltMaterial: '',
  fuelName: '',
  fuelCount: 0,
  remark: ''
})

const columns = [
  {
    title: '熔炼材料',
    key: 'smeltMaterial',
    width: 120
  },
  {
    title: '燃料名称',
    key: 'fuelName',
    width: 120
  },
  {
    title: '所需燃料数量',
    key: 'fuelCount',
    width: 130,
    render: (row: FurnaceRecord) => h(NTag, { type: 'info', size: 'small' }, () => `${row.fuelCount}`)
  },
  {
    title: '备注',
    key: 'remark',
    ellipsis: { tooltip: true }
  },
  {
    title: '操作',
    key: 'actions',
    width: 150,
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
    const response = await request.get('/furnace-category/list')
    categories.value = response.map((c: any) => ({ label: c.name, value: c.id }))
  } catch (error) {
    // ignore
  }
}

const fetchGroupedRecords = async () => {
  loading.value = true
  try {
    const response = await request.get('/furnace-record/grouped')
    groups.value = response
  } catch (error) {
    message.error('获取熔炉记录失败')
  } finally {
    loading.value = false
  }
}

const openCreateModal = () => {
  if (categories.value.length === 0) {
    message.warning('请先创建熔炉分类')
    return
  }
  isEdit.value = false
  currentEditId.value = null
  form.value = {
    categoryId: categories.value[0]?.value ?? null,
    smeltMaterial: '',
    fuelName: '',
    fuelCount: 0,
    remark: ''
  }
  showModal.value = true
}

const openEditModal = (row: FurnaceRecord) => {
  isEdit.value = true
  currentEditId.value = row.id
  form.value = {
    categoryId: row.categoryId,
    smeltMaterial: row.smeltMaterial,
    fuelName: row.fuelName,
    fuelCount: row.fuelCount,
    remark: row.remark || ''
  }
  showModal.value = true
}

const handleSave = async () => {
  if (!form.value.categoryId) {
    message.warning('请选择熔炉分类')
    return
  }
  if (!form.value.smeltMaterial.trim()) {
    message.warning('请输入熔炼材料名称')
    return
  }
  if (!form.value.fuelName.trim()) {
    message.warning('请输入燃料名称')
    return
  }
  saving.value = true
  try {
    if (isEdit.value) {
      await request.put('/furnace-record/update', {
        id: currentEditId.value,
        ...form.value
      })
      message.success('更新成功')
    } else {
      await request.post('/furnace-record/create', form.value)
      message.success('添加成功')
    }
    showModal.value = false
    await fetchGroupedRecords()
  } catch (error) {
    message.error(isEdit.value ? '更新失败' : '添加失败')
  } finally {
    saving.value = false
  }
}

const handleDelete = async (id: number) => {
  try {
    await request.delete(`/furnace-record/delete/${id}`)
    message.success('删除成功')
    await fetchGroupedRecords()
  } catch (error) {
    message.error('删除失败')
  }
}

onMounted(async () => {
  await fetchCategories()
  await fetchGroupedRecords()
})
</script>

<template>
  <div style="max-width: 1000px; margin: 0 auto">
    <NCard title="熔炉时间管理" :bordered="false">
      <template #header-extra>
        <NButton type="primary" @click="openCreateModal">添加记录</NButton>
      </template>
      <NSpin :show="loading">
        <NSpace vertical size="large" v-if="groups.length > 0">
          <NCard
            v-for="group in groups"
            :key="group.categoryId"
            :bordered="false"
            style="background: #fafafa"
          >
            <template #header>
              <NSpace align="center">
                <span style="font-weight: bold; font-size: 16px">{{ group.categoryName }}</span>
                <NTag size="small" round>{{ group.records.length }} 条</NTag>
              </NSpace>
            </template>
            <NDataTable
              v-if="group.records.length > 0"
              :columns="columns"
              :data="group.records"
              :pagination="false"
              :bordered="false"
              size="small"
            />
            <NEmpty v-else description="暂无记录" />
          </NCard>
        </NSpace>
        <NEmpty v-else description="暂无熔炉分类，请先创建分类" />
      </NSpin>
    </NCard>

    <NModal v-model:show="showModal" preset="card" :title="isEdit ? '编辑记录' : '添加记录'" style="width: 450px">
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
