<script setup lang="ts">
import { ref, onMounted, computed } from 'vue'
import { useMessage, NModal, NSpin, NForm, NFormItem, NInput, NInputNumber, NSelect, NRadioGroup, NRadio } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface GameGoal {
  id: number
  goalType: number
  goalName: string
  targetItem: string
  openedCount: number
  pityCount: number
  costPerBox: number
  totalPityCoins: number
  currentCoins: number
  isLucky: number
  targetAmount: number
  currentAmount: number
  unitPrice: number
  isPinned: number
  status: number
  createdAt: string
  updatedAt: string
  progress: number
  convertibleCount: number
  totalNeededCoins: number
  userTotalCoins: number
}

const goals = ref<GameGoal[]>([])
const loading = ref(false)
const showModal = ref(false)
const isEdit = ref(false)
const saving = ref(false)
const currentEditId = ref<number | null>(null)

const statusOptions = [
  { label: '进行中', value: 0 },
  { label: '已完成', value: 1 },
  { label: '已放弃', value: 2 }
]

const form = ref({
  goalType: 1,
  goalName: '',
  targetItem: '',
  openedCount: 0,
  pityCount: 0,
  costPerBox: 0,
  totalPityCoins: 0,
  currentCoins: 0,
  isLucky: 0,
  targetAmount: 0,
  currentAmount: 0,
  unitPrice: 0,
  isPinned: 0,
  status: 0
})

const isBoxType = computed(() => form.value.goalType === 1)

const openCreateModal = () => {
  isEdit.value = false
  currentEditId.value = null
  form.value = {
    goalType: 1, goalName: '', targetItem: '',
    openedCount: 0, pityCount: 0, costPerBox: 0,
    totalPityCoins: 0, currentCoins: 0, isLucky: 0,
    targetAmount: 0, currentAmount: 0, unitPrice: 0,
    isPinned: 0, status: 0
  }
  showModal.value = true
}

const openEditModal = (goal: GameGoal) => {
  isEdit.value = true
  currentEditId.value = goal.id
  form.value = {
    goalType: goal.goalType, goalName: goal.goalName, targetItem: goal.targetItem,
    openedCount: goal.openedCount, pityCount: goal.pityCount, costPerBox: goal.costPerBox,
    totalPityCoins: goal.totalPityCoins, currentCoins: goal.currentCoins, isLucky: goal.isLucky,
    targetAmount: goal.targetAmount, currentAmount: goal.currentAmount, unitPrice: goal.unitPrice,
    isPinned: goal.isPinned, status: goal.status
  }
  showModal.value = true
}

const handleSave = async () => {
  if (!form.value.goalName.trim()) { message.warning('请输入目标名称'); return }
  if (!form.value.targetItem.trim()) { message.warning('请输入目标物品'); return }
  saving.value = true
  try {
    if (isEdit.value && currentEditId.value) {
      await request.put(`/goal/update/${currentEditId.value}`, form.value)
      message.success('更新成功')
    } else {
      await request.post('/goal/create', form.value)
      message.success('目标已记录到命运之书')
    }
    showModal.value = false
    await fetchGoals()
  } catch { message.error('操作失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try {
    await request.delete(`/goal/delete/${id}`)
    message.success('目标已移除')
    await fetchGoals()
  } catch { message.error('删除失败') }
}

const handleTogglePin = async (goal: GameGoal) => {
  try {
    await request.put(`/goal/update/${goal.id}`, { isPinned: goal.isPinned === 1 ? 0 : 1 })
    message.success(goal.isPinned === 1 ? '已取消置顶' : '✦ 已置顶')
    await fetchGoals()
  } catch { message.error('操作失败') }
}

const statusText = (s: number) => ({ 0: '进行中', 1: '已完成', 2: '已放弃' }[s] || '未知')
const statusTagType = (s: number) => s === 0 ? 'magic-tag--green' : s === 1 ? 'magic-tag--gold' : 'magic-tag--red'

const progressColor = (p: number) => {
  if (p >= 100) return 'linear-gradient(90deg, var(--emerald), var(--emerald-light))'
  if (p >= 60) return 'linear-gradient(90deg, var(--gold-dark), var(--gold))'
  return 'linear-gradient(90deg, var(--sapphire), var(--sapphire-light))'
}

const fetchGoals = async () => {
  loading.value = true
  try {
    const response = await request.get('/goal/list')
    goals.value = response
  } catch { message.error('获取目标失败') }
  finally { loading.value = false }
}

onMounted(() => { fetchGoals() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">◆</div>
        <div>
          <div class="magic-page-header__title">游戏目标</div>
          <div class="magic-page-header__subtitle">命运之书 · 追逐你的梦想</div>
        </div>
      </div>
      <button class="magic-btn magic-btn--primary" @click="openCreateModal">✦ 新建目标</button>
    </div>

    <div v-if="loading" class="magic-empty">
      <div class="magic-empty__icon">◈</div>
      <div class="magic-empty__text">加载中...</div>
    </div>

    <div v-else-if="goals.length === 0" class="magic-card" style="text-align: center; padding: 48px">
      <div class="magic-empty__icon">◆</div>
      <div class="magic-empty__text">
        还没有设置游戏目标<br/>
        <span style="color: var(--text-muted); font-size: 0.85rem">点击上方按钮开始规划你的冒险吧</span>
      </div>
    </div>

    <div v-else style="display: flex; flex-direction: column; gap: 16px">
      <div v-for="goal in goals" :key="goal.id" class="goal-card"
        :class="{ pinned: goal.isPinned === 1 }"
      >
        <!-- Top section -->
        <div class="goal-card__head">
          <div class="goal-card__tags">
            <span class="magic-tag" :class="statusTagType(goal.status)">{{ statusText(goal.status) }}</span>
            <span class="magic-tag magic-tag--gold">{{ goal.goalType === 1 ? '🎁 开礼盒' : '📦 攒物资' }}</span>
            <span v-if="goal.isPinned === 1" class="magic-tag magic-tag--amber">✦ 置顶</span>
            <span v-if="goal.isLucky === 1" class="magic-tag magic-tag--purple">🍀 欧皇</span>
          </div>
          <div class="goal-card__actions">
            <button class="magic-btn magic-btn--small" :class="goal.isPinned === 1 ? 'magic-btn--primary' : ''" @click="handleTogglePin(goal)">
              {{ goal.isPinned === 1 ? '取消置顶' : '置顶' }}
            </button>
            <button class="magic-btn magic-btn--small" @click="openEditModal(goal)">编辑</button>
            <button class="magic-btn magic-btn--small magic-btn--danger" @click="handleDelete(goal.id)">删除</button>
          </div>
        </div>

        <h3 class="goal-card__name">{{ goal.goalName }}</h3>
        <div class="goal-card__item">目标物品：{{ goal.targetItem }}</div>

        <!-- Progress bar -->
        <div style="margin: 12px 0 16px">
          <div style="display: flex; justify-content: space-between; font-size: 0.75rem; margin-bottom: 4px">
            <span style="color: var(--text-secondary)">进度</span>
            <span style="color: var(--text-gold); font-family: var(--font-display); font-weight: 600">{{ goal.progress }}%</span>
          </div>
          <div class="magic-progress">
            <div class="magic-progress__fill" :style="{ width: goal.progress + '%', background: progressColor(goal.progress) }"></div>
          </div>
        </div>

        <!-- Stats grid -->
        <div class="goal-stats">
          <div v-if="goal.goalType === 1" class="goal-stat">
            <span class="goal-stat__icon">🎁</span>
            <span class="goal-stat__value">{{ goal.openedCount }}<span class="goal-stat__sep">/</span>{{ goal.pityCount }}</span>
            <span class="goal-stat__label">已开 / 保底</span>
          </div>
          <div v-else class="goal-stat">
            <span class="goal-stat__icon">📦</span>
            <span class="goal-stat__value">{{ goal.currentAmount }}<span class="goal-stat__sep">/</span>{{ goal.targetAmount }}</span>
            <span class="goal-stat__label">已有 / 目标</span>
          </div>
          <div class="goal-stat">
            <span class="goal-stat__icon">📊</span>
            <span class="goal-stat__value">{{ goal.progress }}<span style="font-size:0.7rem">%</span></span>
            <span class="goal-stat__label">进度</span>
          </div>
          <div v-if="goal.goalType === 1" class="goal-stat">
            <span class="goal-stat__icon">🪙</span>
            <span class="goal-stat__value">{{ goal.costPerBox }}</span>
            <span class="goal-stat__label">每盒金币</span>
          </div>
          <div v-if="goal.goalType === 1" class="goal-stat">
            <span class="goal-stat__icon">💰</span>
            <span class="goal-stat__value">{{ goal.totalPityCoins.toLocaleString() }}</span>
            <span class="goal-stat__label">保底总金币</span>
          </div>
          <div v-if="goal.goalType === 2" class="goal-stat">
            <span class="goal-stat__icon">🪙</span>
            <span class="goal-stat__value">{{ goal.unitPrice }}</span>
            <span class="goal-stat__label">物资单价</span>
          </div>
          <div class="goal-stat">
            <span class="goal-stat__icon">💎</span>
            <span class="goal-stat__value">{{ goal.totalNeededCoins.toLocaleString() }}</span>
            <span class="goal-stat__label">总需金币</span>
          </div>
          <div v-if="goal.isPinned === 1" class="goal-stat goal-stat--accent">
            <span class="goal-stat__icon">🪙</span>
            <span class="goal-stat__value">{{ goal.userTotalCoins.toLocaleString() }}</span>
            <span class="goal-stat__label">当前总金币</span>
          </div>
          <div v-if="goal.isPinned === 1" class="goal-stat goal-stat--accent">
            <span class="goal-stat__icon">{{ goal.goalType === 1 ? '🎁' : '📦' }}</span>
            <span class="goal-stat__value">{{ goal.convertibleCount }}</span>
            <span class="goal-stat__label">可兑换数量</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <NModal v-model:show="showModal" preset="card" :title="isEdit ? '✦ 编辑目标' : '✦ 新建目标'" style="max-width: 550px; width: 90vw">
      <NSpin :show="saving">
        <NForm :model="form" label-placement="left" label-width="100">
          <NFormItem label="目标类型">
            <NRadioGroup v-model:value="form.goalType">
              <NRadio :value="1">🎁 开礼盒</NRadio>
              <NRadio :value="2">📦 攒物资</NRadio>
            </NRadioGroup>
          </NFormItem>
          <NFormItem label="目标名称" required>
            <NInput v-model:value="form.goalName" placeholder="如：开圣诞礼盒" />
          </NFormItem>
          <NFormItem label="目标物品" required>
            <NInput v-model:value="form.targetItem" placeholder="如：圣诞套装" />
          </NFormItem>

          <template v-if="isBoxType">
            <NFormItem label="已开礼盒数">
              <NInputNumber v-model:value="form.openedCount" :min="0" style="width: 100%" />
            </NFormItem>
            <NFormItem label="保底礼盒数">
              <NInputNumber v-model:value="form.pityCount" :min="0" style="width: 100%" />
            </NFormItem>
            <NFormItem label="每盒金币">
              <NInputNumber v-model:value="form.costPerBox" :min="0" style="width: 100%" />
            </NFormItem>
            <NFormItem label="保底总金">
              <span style="line-height: 34px; color: var(--text-secondary)">{{ form.pityCount * form.costPerBox }} 金币</span>
            </NFormItem>
            <NFormItem v-if="form.isPinned !== 1" label="当前金币">
              <NInputNumber v-model:value="form.currentCoins" :min="0" style="width: 100%" />
            </NFormItem>
            <NFormItem v-else label="当前金币">
              <span style="line-height: 34px; color: var(--text-gold)">✦ 置顶中，自动同步总金币</span>
            </NFormItem>
            <NFormItem label="欧皇">
              <NRadioGroup v-model:value="form.isLucky">
                <NRadio :value="0">否</NRadio>
                <NRadio :value="1">🍀 是</NRadio>
              </NRadioGroup>
            </NFormItem>
          </template>

          <template v-else>
            <NFormItem label="目标数量">
              <NInputNumber v-model:value="form.targetAmount" :min="0" style="width: 100%" />
            </NFormItem>
            <NFormItem label="当前已有">
              <NInputNumber v-model:value="form.currentAmount" :min="0" style="width: 100%" />
            </NFormItem>
            <NFormItem label="物资单价">
              <NInputNumber v-model:value="form.unitPrice" :min="0" style="width: 100%" />
            </NFormItem>
          </template>

          <NFormItem label="置顶">
            <NRadioGroup v-model:value="form.isPinned">
              <NRadio :value="0">否</NRadio>
              <NRadio :value="1">✦ 是</NRadio>
            </NRadioGroup>
          </NFormItem>
          <NFormItem label="状态">
            <NSelect v-model:value="form.status" :options="statusOptions" style="width: 100%" />
          </NFormItem>
        </NForm>
      </NSpin>
      <template #footer>
        <div style="display: flex; justify-content: flex-end; gap: 8px; margin-top: 16px">
          <button class="magic-btn magic-btn--small" @click="showModal = false">取消</button>
          <button class="magic-btn magic-btn--primary magic-btn--small" @click="handleSave" :disabled="saving">保存</button>
        </div>
      </template>
    </NModal>
  </div>
</template>

<style scoped>
.goal-card {
  background: linear-gradient(135deg, var(--bg-card), var(--bg-elevated));
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-lg);
  padding: 20px 24px;
  transition: all 0.3s;
}

.goal-card:hover {
  border-color: var(--border-gold-glow);
  box-shadow: var(--shadow-glow);
}

.goal-card.pinned {
  border-color: var(--border-gold-dim);
  background: linear-gradient(135deg, rgba(201, 168, 76, 0.06), rgba(17, 21, 42, 1));
}

.goal-card__head {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
  margin-bottom: 8px;
}

.goal-card__tags {
  display: flex;
  gap: 6px;
  flex-wrap: wrap;
}

.goal-card__actions {
  display: flex;
  gap: 6px;
}

.goal-card__name {
  font-family: var(--font-display);
  font-size: 1.1rem;
  font-weight: 700;
  color: var(--text-primary);
  margin: 4px 0 2px;
}

.goal-card__item {
  font-size: 0.85rem;
  color: var(--text-secondary);
}

.goal-stats {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(130px, 1fr));
  gap: 10px;
}

.goal-stat {
  background: rgba(255, 255, 255, 0.02);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  padding: 10px 14px;
  text-align: center;
}

.goal-stat--accent {
  border-color: rgba(201, 168, 76, 0.2);
  background: rgba(201, 168, 76, 0.04);
}

.goal-stat__icon { font-size: 1.1rem; display: block; margin-bottom: 2px; }
.goal-stat__value {
  font-family: var(--font-display);
  font-size: 1.1rem;
  font-weight: 700;
  color: var(--text-gold-bright);
}
.goal-stat__sep {
  color: var(--text-muted);
  font-size: 0.85rem;
  margin: 0 2px;
}
.goal-stat__label {
  font-family: var(--font-display);
  font-size: 0.6rem;
  color: var(--text-muted);
  text-transform: uppercase;
  letter-spacing: 0.08em;
  display: block;
  margin-top: 2px;
}
</style>
