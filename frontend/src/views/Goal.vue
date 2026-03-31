<script setup lang="ts">
import { ref, onMounted, computed, h } from 'vue'
import { NCard, NButton, NSpace, NModal, NForm, NFormItem, NInput, NInputNumber, NSelect, NProgress, NTag, NPopconfirm, NGrid, NGi, NStatistic, NSpin, NRadioGroup, NRadio } from 'naive-ui'
import { useMessage } from 'naive-ui'
import request from '../utils/request'
import { marked } from 'marked'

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
const predicting = ref(false)
const predictionTip = ref('正在分析您的目标数据...')
const predictionResult = ref('')
const showPrediction = ref(false)

const goalTypeOptions = [
  { label: '🎁 开礼盒', value: 1 },
  { label: '📦 攒物资', value: 2 }
]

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
  }
  showModal.value = true
}

const openEditModal = (goal: GameGoal) => {
  isEdit.value = true
  currentEditId.value = goal.id
  form.value = {
    goalType: goal.goalType,
    goalName: goal.goalName,
    targetItem: goal.targetItem,
    openedCount: goal.openedCount,
    pityCount: goal.pityCount,
    costPerBox: goal.costPerBox,
    totalPityCoins: goal.totalPityCoins,
    currentCoins: goal.currentCoins,
    isLucky: goal.isLucky,
    targetAmount: goal.targetAmount,
    currentAmount: goal.currentAmount,
    unitPrice: goal.unitPrice,
    isPinned: goal.isPinned,
    status: goal.status
  }
  showModal.value = true
}

const handleSave = async () => {
  if (!form.value.goalName.trim()) {
    message.warning('请输入目标名称')
    return
  }
  if (!form.value.targetItem.trim()) {
    message.warning('请输入目标物品')
    return
  }
  saving.value = true
  try {
    if (isEdit.value && currentEditId.value) {
      await request.put(`/goal/update/${currentEditId.value}`, form.value)
      message.success('更新成功')
    } else {
      await request.post('/goal/create', form.value)
      message.success('创建成功')
    }
    showModal.value = false
    await fetchGoals()
  } catch (error) {
    message.error('操作失败')
  } finally {
    saving.value = false
  }
}

const handleDelete = async (id: number) => {
  try {
    await request.delete(`/goal/delete/${id}`)
    message.success('删除成功')
    await fetchGoals()
  } catch (error) {
    message.error('删除失败')
  }
}

const handleTogglePin = async (goal: GameGoal) => {
  try {
    await request.put(`/goal/update/${goal.id}`, { isPinned: goal.isPinned === 1 ? 0 : 1 })
    message.success(goal.isPinned === 1 ? '已取消置顶' : '已置顶')
    await fetchGoals()
  } catch (error) {
    message.error('操作失败')
  }
}

const statusText = (status: number) => {
  const map: Record<number, string> = { 0: '进行中', 1: '已完成', 2: '已放弃' }
  return map[status] || '未知'
}

const statusType = (status: number) => {
  const map: Record<number, 'success' | 'default' | 'warning'> = { 0: 'success', 1: 'default', 2: 'warning' }
  return map[status] || 'default'
}

const progressColor = (progress: number) => {
  if (progress >= 100) return '#18a058'
  if (progress >= 60) return '#f0a020'
  return '#2080f0'
}

const fetchGoals = async () => {
  loading.value = true
  try {
    const response = await request.get('/goal/list')
    goals.value = response
  } catch (error) {
    console.error('获取目标失败:', error)
    message.error('获取目标失败')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchGoals()
})

const pinnedGoal = computed(() => goals.value.find(g => g.isPinned === 1))

const predictionHtml = computed(() => {
  if (!predictionResult.value) return ''
  return marked(predictionResult.value) as string
})

const handlePredict = async () => {
  if (!pinnedGoal.value) {
    message.warning('请先设置一个置顶目标')
    return
  }
  predicting.value = true
  predictionResult.value = ''
  showPrediction.value = true

  const tips = [
    '正在分析您的目标数据...',
    '正在查询近7天金币收入趋势...',
    '正在计算目标完成进度...',
    'AI 正在生成预测建议...',
    '即将完成，请稍候...'
  ]
  let tipIndex = 0
  const tipTimer = setInterval(() => {
    tipIndex = (tipIndex + 1) % tips.length
    predictionTip.value = tips[tipIndex]
  }, 3000)

  try {
    const response = await request.post('/goal/prediction')
    predictionResult.value = response
  } catch (error) {
    message.error('预测失败，请稍后重试')
    showPrediction.value = false
  } finally {
    clearInterval(tipTimer)
    predicting.value = false
  }
}
</script>

<template>
  <div style="max-width: 1000px; margin: 0 auto">
    <NCard title="游戏目标" :bordered="false">
      <template #header-extra>
        <NButton type="primary" @click="openCreateModal">+ 新建目标</NButton>
      </template>

      <NSpin :show="loading">
        <NSpace vertical size="large" v-if="goals.length > 0">
          <NCard
            v-for="goal in goals"
            :key="goal.id"
            :bordered="false"
            :style="{ background: goal.isPinned === 1 ? '#fff7e6' : '#f5f5f5' }"
          >
            <NSpace justify="space-between" align="start">
              <NSpace vertical :size="8" style="flex: 1">
                <NSpace align="center" :size="8">
                  <span style="font-size: 18px; font-weight: bold">{{ goal.goalName }}</span>
                  <NTag v-if="goal.isPinned === 1" type="warning" size="small">📌 置顶</NTag>
                  <NTag :type="statusType(goal.status)" size="small">{{ statusText(goal.status) }}</NTag>
                  <NTag type="info" size="small">{{ goal.goalType === 1 ? '🎁 开礼盒' : '📦 攒物资' }}</NTag>
                  <NTag v-if="goal.isLucky === 1" type="success" size="small">🍀 欧皇</NTag>
                </NSpace>
                <span style="color: #666">目标物品：{{ goal.targetItem }}</span>

                <NProgress
                  type="line"
                  :percentage="goal.progress"
                  :color="progressColor(goal.progress)"
                  :height="16"
                  :border-radius="8"
                />

                <NGrid :cols="goal.goalType === 1 ? 4 : 3" :x-gap="16">
                  <NGi v-if="goal.goalType === 1">
                    <NStatistic label="已开/保底">
                      <template #prefix><span>🎁</span></template>
                      {{ goal.openedCount }} / {{ goal.pityCount }}
                    </NStatistic>
                  </NGi>
                  <NGi v-else>
                    <NStatistic label="已有/目标">
                      <template #prefix><span>📦</span></template>
                      {{ goal.currentAmount }} / {{ goal.targetAmount }}
                    </NStatistic>
                  </NGi>
                  <NGi>
                    <NStatistic label="进度">
                      <template #prefix><span>📊</span></template>
                      {{ goal.progress }}%
                    </NStatistic>
                  </NGi>
                  <NGi v-if="goal.goalType === 1">
                    <NStatistic label="每盒金币">
                      <template #prefix><span>🪙</span></template>
                      {{ goal.costPerBox }}
                    </NStatistic>
                  </NGi>
                  <NGi v-if="goal.goalType === 1">
                    <NStatistic label="保底总金币">
                      <template #prefix><span>💰</span></template>
                      {{ goal.totalPityCoins }}
                    </NStatistic>
                  </NGi>
                  <NGi v-if="goal.goalType === 2">
                    <NStatistic label="物资单价">
                      <template #prefix><span>🪙</span></template>
                      {{ goal.unitPrice }}
                    </NStatistic>
                  </NGi>
                  <NGi>
                    <NStatistic label="总需金币">
                      <template #prefix><span>💎</span></template>
                      {{ goal.totalNeededCoins }}
                    </NStatistic>
                  </NGi>
                </NGrid>

                <NGrid :cols="2" :x-gap="16" v-if="goal.isPinned === 1">
                  <NGi>
                    <NStatistic label="当前总金币（自动同步）">
                      <template #prefix><span>🪙</span></template>
                      {{ goal.userTotalCoins }}
                    </NStatistic>
                  </NGi>
                  <NGi>
                    <NStatistic label="可兑换数量">
                      <template #prefix><span>{{ goal.goalType === 1 ? '🎁' : '📦' }}</span></template>
                      {{ goal.convertibleCount }}
                    </NStatistic>
                  </NGi>
                </NGrid>
              </NSpace>

              <NSpace vertical :size="8">
                <NButton size="small" :type="goal.isPinned === 1 ? 'warning' : 'default'" @click="handleTogglePin(goal)">
                  {{ goal.isPinned === 1 ? '取消置顶' : '📌 置顶' }}
                </NButton>
                <NButton v-if="goal.isPinned === 1" size="small" type="info" @click="handlePredict" :loading="predicting">
                  🤖 AI 预测
                </NButton>
                <NButton size="small" @click="openEditModal(goal)">编辑</NButton>
                <NPopconfirm @positive-click="handleDelete(goal.id)">
                  <template #trigger>
                    <NButton size="small" type="error">删除</NButton>
                  </template>
                  确定删除这个目标吗？
                </NPopconfirm>
              </NSpace>
            </NSpace>
          </NCard>

          <NCard
            v-if="pinnedGoal && showPrediction"
            :bordered="false"
            style="background: linear-gradient(135deg, #f0f7ff 0%, #e8f4fd 100%)"
          >
            <NSpace vertical :size="12">
              <NSpace align="center" :size="8">
                <span style="font-size: 16px; font-weight: bold">🤖 AI 目标预测</span>
                <NButton text size="tiny" @click="showPrediction = false" style="margin-left: auto; color: #999">✕ 关闭</NButton>
              </NSpace>

              <div v-if="predicting" style="padding: 24px 0; text-align: center">
                <NSpin :show="true" size="medium" />
                <p style="margin-top: 16px; color: #666; font-size: 14px">{{ predictionTip }}</p>
                <NProgress
                  type="line"
                  :percentage="100"
                  :height="6"
                  :border-radius="3"
                  color="#2080f0"
                  status="info"
                  processing
                  style="margin-top: 16px"
                />
              </div>

              <div v-else-if="predictionResult" class="prediction-content" v-html="predictionHtml"></div>
            </NSpace>
          </NCard>
        </NSpace>

        <div v-else style="text-align: center; padding: 40px; color: #999">
          <p style="font-size: 16px">还没有设置游戏目标</p>
          <p>点击上方"新建目标"开始规划吧！</p>
        </div>
      </NSpin>
    </NCard>

    <NModal v-model:show="showModal" preset="card" :title="isEdit ? '编辑目标' : '新建目标'" style="width: 550px">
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
            <NFormItem label="保底总金币">
              <span style="line-height: 34px; color: #666">{{ form.pityCount * form.costPerBox }} 金币</span>
            </NFormItem>
            <NFormItem v-if="form.isPinned !== 1" label="当前金币">
              <NInputNumber v-model:value="form.currentCoins" :min="0" style="width: 100%" />
            </NFormItem>
            <NFormItem v-else label="当前金币">
              <span style="line-height: 34px; color: #f0a020">📌 置顶中，自动同步总金币</span>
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
              <NRadio :value="1">📌 是</NRadio>
            </NRadioGroup>
          </NFormItem>
          <NFormItem label="状态">
            <NSelect v-model:value="form.status" :options="statusOptions" style="width: 100%" />
          </NFormItem>
        </NForm>
      </NSpin>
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
.prediction-content :deep(h1),
.prediction-content :deep(h2),
.prediction-content :deep(h3) {
  margin: 16px 0 8px;
  font-weight: 600;
}

.prediction-content :deep(h1) {
  font-size: 20px;
}

.prediction-content :deep(h2) {
  font-size: 17px;
}

.prediction-content :deep(h3) {
  font-size: 15px;
}

.prediction-content :deep(p) {
  margin: 8px 0;
  line-height: 1.8;
  color: #333;
}

.prediction-content :deep(ul),
.prediction-content :deep(ol) {
  padding-left: 20px;
  margin: 8px 0;
}

.prediction-content :deep(li) {
  line-height: 1.8;
  margin: 4px 0;
  color: #333;
}

.prediction-content :deep(strong) {
  color: #18a058;
}

.prediction-content :deep(blockquote) {
  border-left: 4px solid #2080f0;
  padding: 8px 16px;
  margin: 12px 0;
  background: rgba(32, 128, 240, 0.05);
  border-radius: 0 8px 8px 0;
}

.prediction-content :deep(code) {
  background: #f5f5f5;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 13px;
}

.prediction-content :deep(hr) {
  border: none;
  border-top: 1px solid #e0e0e0;
  margin: 16px 0;
}
</style>
