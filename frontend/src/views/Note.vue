<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useMessage, NModal, NInput, NPopconfirm } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface UserNote {
  id: number
  content: string
  createdAt: string
}

const notes = ref<UserNote[]>([])
const loading = ref(false)
const saving = ref(false)
const modalVisible = ref(false)
const isEdit = ref(false)
const editingId = ref<number | null>(null)
const formContent = ref('')

const fetchList = async () => {
  loading.value = true
  try {
    notes.value = await request.get('/note/list')
  } catch {
    message.error('获取便签列表失败')
  } finally {
    loading.value = false
  }
}

const openCreate = () => {
  isEdit.value = false
  editingId.value = null
  formContent.value = ''
  modalVisible.value = true
}

const openEdit = (note: UserNote) => {
  isEdit.value = true
  editingId.value = note.id
  formContent.value = note.content
  modalVisible.value = true
}

const handleSubmit = async () => {
  if (!formContent.value.trim()) {
    message.warning('请写下点什么')
    return
  }
  saving.value = true
  try {
    if (isEdit.value && editingId.value) {
      await request.put(`/note/update/${editingId.value}`, { content: formContent.value.trim() })
      message.success('便签已更新')
    } else {
      await request.post('/note/create', { content: formContent.value.trim() })
      message.success('新便签已记下')
    }
    modalVisible.value = false
    await fetchList()
  } catch (error: any) {
    message.error(error?.message || '操作失败')
  } finally {
    saving.value = false
  }
}

const handleDelete = async (id: number) => {
  try {
    await request.delete(`/note/delete/${id}`)
    message.success('便签已撕掉')
    await fetchList()
  } catch {
    message.error('删除失败')
  }
}

const confirmDelete = (id: number) => {
  handleDelete(id)
}

const formatNotePreview = (content: string): string => {
  // Remove markdown syntax for preview
  return content
    .replace(/```[\s\S]*?```/g, '[代码]')
    .replace(/#{1,6}\s/g, '')
    .replace(/\*\*/g, '')
    .replace(/\*/g, '')
    .replace(/\[([^\]]+)\]\([^)]+\)/g, '$1')
    .replace(/>\s/g, '')
    .replace(/- /g, '')
    .replace(/\n+/g, ' ')
    .trim()
}

onMounted(() => { fetchList() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">✎</div>
        <div>
          <div class="magic-page-header__title">便签本</div>
          <div class="magic-page-header__subtitle">随手记，随时翻</div>
        </div>
      </div>
      <button class="magic-btn magic-btn--primary" @click="openCreate">✦ 写便签</button>
    </div>

    <!-- Loading state -->
    <div v-if="loading" class="note-grid">
      <div v-for="i in 6" :key="i" class="note-card note-card--skeleton">
        <div class="note-card__skeleton-line" style="width: 80%"></div>
        <div class="note-card__skeleton-line" style="width: 60%"></div>
        <div class="note-card__skeleton-line" style="width: 40%"></div>
      </div>
    </div>

    <!-- Empty state -->
    <div v-else-if="notes.length === 0" class="magic-card" style="text-align: center; padding: 48px 24px">
      <div class="magic-empty__icon">✎</div>
      <div class="magic-empty__text">便签本还是空的</div>
      <p style="color: var(--text-muted); font-size: 0.85rem; margin-top: 8px">
        点击上方按钮，记下你的灵感或备忘吧
      </p>
    </div>

    <!-- Note card wall -->
    <div v-else class="note-grid">
      <div
        v-for="note in notes"
        :key="note.id"
        class="note-card"
        @click="openEdit(note)"
      >
        <NPopconfirm
          @positive-click="confirmDelete(note.id)"
          placement="left"
        >
          <template #trigger>
            <button
              class="note-card__delete"
              @click.stop
              title="删除"
            >×</button>
          </template>
          确定撕掉这条便签？
        </NPopconfirm>
        <div class="note-card__content">{{ formatNotePreview(note.content) }}</div>
        <div class="note-card__date">{{ note.createdAt }}</div>
      </div>
    </div>

    <!-- Create / Edit Modal -->
    <NModal v-model:show="modalVisible" preset="card" :title="isEdit ? '✎ 编辑便签' : '✎ 写便签'" style="max-width: 560px; width: 90vw">
      <div class="note-editor">
        <div class="note-editor__label">内容</div>
        <NInput
          v-model:value="formContent"
          type="textarea"
          :rows="6"
          placeholder="随便写点什么…"
          :autosize="{ minRows: 4, maxRows: 12 }"
          style="font-size: 0.95rem; line-height: 1.7"
        />
        <div class="note-editor__hint">支持 Markdown 格式</div>
      </div>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
          <button class="magic-btn magic-btn--small" @click="modalVisible = false">取消</button>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="handleSubmit" :disabled="saving">
            {{ isEdit ? '保存' : '记下' }}
          </button>
        </div>
      </template>
    </NModal>
  </div>
</template>

<style scoped>
/* ---- Note Grid ---- */
.note-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 16px;
}

/* ---- Note Card ---- */
.note-card {
  background: linear-gradient(135deg, var(--bg-card) 0%, var(--bg-elevated) 100%);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-lg);
  padding: 20px;
  cursor: pointer;
  position: relative;
  transition: all 0.3s;
  box-shadow: var(--shadow-card);
  display: flex;
  flex-direction: column;
  min-height: 120px;
}

.note-card:hover {
  border-color: var(--border-gold-glow);
  box-shadow: var(--shadow-glow);
  transform: translateY(-2px);
}

.note-card::before {
  content: '';
  position: absolute;
  top: -1px;
  left: 20%;
  right: 20%;
  height: 1px;
  background: linear-gradient(90deg, transparent, var(--border-gold-dim), transparent);
  opacity: 0;
  transition: opacity 0.5s;
}

.note-card:hover::before {
  opacity: 1;
}

/* ---- Delete Button ---- */
.note-card__delete {
  position: absolute;
  top: 8px;
  right: 10px;
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: none;
  border: none;
  color: var(--text-muted);
  font-size: 1.1rem;
  cursor: pointer;
  border-radius: var(--radius-sm);
  opacity: 0;
  transition: all 0.3s;
  line-height: 1;
  z-index: 1;
}

.note-card:hover .note-card__delete {
  opacity: 1;
}

.note-card__delete:hover {
  color: var(--ruby-light);
  background: rgba(192, 64, 80, 0.15);
}

/* ---- Card Content ---- */
.note-card__content {
  flex: 1;
  font-size: 0.9rem;
  line-height: 1.7;
  color: var(--text-primary);
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 6;
  -webkit-box-orient: vertical;
  word-break: break-word;
  white-space: pre-wrap;
}

/* ---- Card Date ---- */
.note-card__date {
  font-size: 0.7rem;
  color: var(--text-muted);
  margin-top: 12px;
  text-align: right;
  font-family: var(--font-display);
  letter-spacing: 0.05em;
}

/* ---- Skeleton loading ---- */
.note-card--skeleton {
  cursor: default;
  pointer-events: none;
}

.note-card--skeleton:hover {
  transform: none;
  border-color: var(--border-subtle);
  box-shadow: var(--shadow-card);
}

.note-card__skeleton-line {
  height: 12px;
  background: linear-gradient(90deg, rgba(255,255,255,0.04) 0%, rgba(255,255,255,0.08) 50%, rgba(255,255,255,0.04) 100%);
  background-size: 200% 100%;
  animation: shimmer 1.5s ease-in-out infinite;
  border-radius: 4px;
  margin-bottom: 10px;
}

@keyframes shimmer {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}

/* ---- Editor ---- */
.note-editor {
  padding: 4px 0;
}

.note-editor__label {
  font-family: var(--font-display);
  font-size: 0.7rem;
  font-weight: 600;
  color: var(--text-secondary);
  text-transform: uppercase;
  letter-spacing: 0.1em;
  margin-bottom: 8px;
}

.note-editor__hint {
  font-size: 0.75rem;
  color: var(--text-muted);
  margin-top: 6px;
}
</style>
