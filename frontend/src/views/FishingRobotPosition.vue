<script setup lang="ts">
import { ref, onMounted, h } from 'vue'
import { useMessage, NButton, NSpace, NPopconfirm, NDataTable, NModal, NForm, NFormItem, NInput, NInputNumber } from 'naive-ui'
import type { DataTableColumns } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface Position {
  id: number; name: string; sortOrder: number; createdAt: string
}

const columns: DataTableColumns<Position> = [
  { title: '排序', key: 'sortOrder', width: 80 },
  { title: '位置名称', key: 'name' },
  { title: '创建时间', key: 'createdAt' },
  {
    title: '操作', key: 'actions', width: 140,
    render: (row) => {
      return h(NSpace, { size: 'small' }, () => [
        h(NButton, { size: 'small', onClick: () => openEdit(row) }, () => '编辑'),
        h(NPopconfirm, { onPositiveClick: () => handleDelete(row.id) }, {
          trigger: () => h(NButton, { size: 'small', type: 'error', quaternary: true }, () => '删除'),
          default: () => '确定删除该位置？'
        })
      ])
    }
  }
]

const records = ref<Position[]>([])
const loading = ref(false)
const saving = ref(false)
const modalVisible = ref(false)
const isEdit = ref(false)

const form = ref({ id: null as number | null, name: '', sortOrder: 0 })

const fetchList = async () => {
  loading.value = true
  try { records.value = await request.get('/fishing-robot-position/list') }
  catch { message.error('获取位置列表失败') }
  finally { loading.value = false }
}

const openCreate = () => { isEdit.value = false; form.value = { id: null, name: '', sortOrder: 0 }; modalVisible.value = true }
const openEdit = (row: Position) => { isEdit.value = true; form.value = { id: row.id, name: row.name, sortOrder: row.sortOrder }; modalVisible.value = true }

const handleSubmit = async () => {
  if (!form.value.name.trim()) { message.warning('请输入位置名称'); return }
  saving.value = true
  try {
    if (isEdit.value) {
      await request.put('/fishing-robot-position/update', { id: form.value.id, name: form.value.name.trim(), sortOrder: form.value.sortOrder })
      message.success('位置已更新')
    } else {
      await request.post('/fishing-robot-position/create', { name: form.value.name.trim(), sortOrder: form.value.sortOrder })
      message.success('新位置已添加')
    }
    modalVisible.value = false; await fetchList()
  } catch (error: any) { message.error(error?.message || '操作失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try { await request.delete(`/fishing-robot-position/delete/${id}`); message.success('已删除'); await fetchList() }
  catch { message.error('删除失败') }
}

onMounted(() => { fetchList() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">▦</div>
        <div>
          <div class="magic-page-header__title">机器人位置</div>
          <div class="magic-page-header__subtitle">管理钓鱼机器人的放置位置</div>
        </div>
      </div>
      <button class="magic-btn magic-btn--primary" @click="openCreate">✦ 新增位置</button>
    </div>

    <div class="magic-card">
      <div v-if="records.length === 0 && !loading" class="magic-empty" style="padding: 32px">
        <div class="magic-empty__icon">▦</div>
        <div class="magic-empty__text">暂无位置，点击右上角新增</div>
      </div>
      <NDataTable v-else :columns="columns" :data="records" :loading="loading" :bordered="false" size="small" :pagination="false" />
    </div>

    <NModal v-model:show="modalVisible" preset="card" :title="isEdit ? '▦ 编辑位置' : '▦ 新增位置'" style="max-width: 400px; width: 90vw">
      <NForm :model="form" label-placement="left" label-width="80">
        <NFormItem label="位置名称" required>
          <NInput v-model:value="form.name" placeholder="如：九曲花街-小岛残骸" />
        </NFormItem>
        <NFormItem label="排序">
          <NInputNumber v-model:value="form.sortOrder" :min="0" style="width: 100%" placeholder="数值越小越靠前" />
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
  </div>
</template>
