<script setup lang="ts">
import { ref, onMounted, h } from 'vue'
import { useMessage, NButton, NSpace, NPopconfirm, NDataTable, NModal, NForm, NFormItem, NInput } from 'naive-ui'
import type { DataTableColumns } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface Character {
  id: number; userId: number; name: string; createdAt: string; updatedAt: string
}

const columns: DataTableColumns<Character> = [
  { title: 'ID', key: 'id', width: 80 },
  { title: '角色名', key: 'name' },
  { title: '创建时间', key: 'createdAt' },
  {
    title: '操作',
    key: 'actions',
    width: 140,
    render: (row) => {
      return h(NSpace, { size: 'small' }, () => [
        h(NButton, { size: 'small', onClick: () => openEdit(row) }, () => '编辑'),
        h(NPopconfirm, { onPositiveClick: () => handleDelete(row.id) }, {
          trigger: () => h(NButton, { size: 'small', type: 'error', quaternary: true }, () => '删除'),
          default: () => '确定删除该角色？'
        })
      ])
    }
  }
]

const records = ref<Character[]>([])
const loading = ref(false)
const saving = ref(false)
const modalVisible = ref(false)
const isEdit = ref(false)

const form = ref({ id: null as number | null, name: '' })

const fetchList = async () => {
  loading.value = true
  try { records.value = await request.get('/character/list') }
  catch { message.error('获取角色列表失败') }
  finally { loading.value = false }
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
    modalVisible.value = false; await fetchList()
  } catch (error: any) { message.error(error?.message || '操作失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try { await request.delete(`/character/delete/${id}`); message.success('角色已删除'); await fetchList() }
  catch { message.error('删除失败') }
}

onMounted(() => { fetchList() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">♢</div>
        <div>
          <div class="magic-page-header__title">角色管理</div>
          <div class="magic-page-header__subtitle">管理你的冒险者名单</div>
        </div>
      </div>
      <button class="magic-btn magic-btn--primary" @click="openCreate">✦ 新增角色</button>
    </div>

    <div class="magic-card">
      <div v-if="records.length === 0 && !loading" class="magic-empty" style="padding: 32px">
        <div class="magic-empty__icon">♢</div>
        <div class="magic-empty__text">还没有角色，点击上方按钮创建</div>
      </div>
      <NDataTable v-else :columns="columns" :data="records" :loading="loading" :bordered="false" size="small" :pagination="false" />
    </div>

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
  </div>
</template>
