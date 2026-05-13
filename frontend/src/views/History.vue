<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useMessage } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface Record {
  id: number
  userId: number
  date: string
  balanceChange: number
  createdAt: string
}

const records = ref<Record[]>([])
const loading = ref(false)

const fetchRecords = async () => {
  loading.value = true
  try {
    const response = await request.get('/record/list')
    records.value = response
  } catch (error) {
    console.error('获取记录失败:', error)
    message.error('获取记录失败')
  } finally {
    loading.value = false
  }
}

const formatDate = (dateStr: string) => {
  const d = new Date(dateStr)
  const month = d.getMonth() + 1
  const day = d.getDate()
  const hour = d.getHours().toString().padStart(2, '0')
  const min = d.getMinutes().toString().padStart(2, '0')
  return `${month}月${day}日 ${hour}:${min}`
}

onMounted(() => {
  fetchRecords()
})
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">◉</div>
        <div>
          <div class="magic-page-header__title">历史记录</div>
          <div class="magic-page-header__subtitle">查看金币收支的时间线</div>
        </div>
      </div>
      <div class="magic-tag magic-tag--gold">{{ records.length }} 条记录</div>
    </div>

    <div v-if="loading" class="magic-empty">
      <div class="magic-empty__icon">◈</div>
      <div class="magic-empty__text">加载中...</div>
    </div>

    <div v-else-if="records.length === 0" class="magic-card" style="text-align: center; padding: 48px">
      <div class="magic-empty__icon">◎</div>
      <div class="magic-empty__text">还没有记录</div>
    </div>

    <div v-else class="timeline">
      <div
        v-for="(record, index) in records"
        :key="record.id"
        class="timeline-item"
        :class="{ positive: record.balanceChange > 0, negative: record.balanceChange < 0 }"
        :style="{ animationDelay: index * 0.04 + 's' }"
      >
        <div class="timeline-dot">
          <span v-if="record.balanceChange > 0">↑</span>
          <span v-else-if="record.balanceChange < 0">↓</span>
          <span v-else>—</span>
        </div>
        <div class="timeline-line"></div>
        <div class="timeline-content magic-card magic-card--compact">
          <div class="timeline-row">
            <span class="timeline-date">{{ record.date }}</span>
            <span
              class="timeline-value"
              :class="{ up: record.balanceChange > 0, down: record.balanceChange < 0 }"
            >
              {{ record.balanceChange > 0 ? '+' : '' }}{{ record.balanceChange.toLocaleString() }}
            </span>
          </div>
          <div class="timeline-row">
            <span class="timeline-created">{{ formatDate(record.createdAt) }}</span>
            <span class="timeline-tag" :class="record.balanceChange > 0 ? 'up' : record.balanceChange < 0 ? 'down' : ''">
              {{ record.balanceChange > 0 ? '收入' : record.balanceChange < 0 ? '支出' : '持平' }}
            </span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.timeline {
  display: flex;
  flex-direction: column;
  gap: 4px;
  max-width: 700px;
}

.timeline-item {
  display: flex;
  align-items: stretch;
  gap: 16px;
  animation: fadeSlideIn 0.4s ease-out both;
}

@keyframes fadeSlideIn {
  from { opacity: 0; transform: translateX(-10px); }
  to { opacity: 1; transform: translateX(0); }
}

.timeline-dot {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 32px;
  min-width: 32px;
  height: 32px;
  border-radius: 50%;
  font-size: 0.75rem;
  font-weight: bold;
  margin-top: 8px;
  position: relative;
  z-index: 1;
}

.timeline-item.positive .timeline-dot {
  background: rgba(45, 138, 110, 0.2);
  color: var(--emerald-light);
  border: 1px solid rgba(45, 138, 110, 0.4);
}

.timeline-item.negative .timeline-dot {
  background: rgba(192, 64, 80, 0.2);
  color: var(--ruby-light);
  border: 1px solid rgba(192, 64, 80, 0.4);
}

.timeline-line {
  width: 1px;
  min-width: 1px;
  background: var(--border-subtle);
  margin: 0 auto;
}

.timeline-item:last-child .timeline-line {
  display: none;
}

.timeline-content {
  flex: 1;
  margin-bottom: 4px;
}

.timeline-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.timeline-date {
  font-family: var(--font-display);
  font-size: 0.9rem;
  font-weight: 600;
  color: var(--text-primary);
}

.timeline-value {
  font-family: var(--font-display);
  font-size: 1rem;
  font-weight: 700;
}

.timeline-value.up { color: var(--emerald-light); }
.timeline-value.down { color: var(--ruby-light); }

.timeline-created {
  font-size: 0.75rem;
  color: var(--text-muted);
}

.timeline-tag {
  font-size: 0.65rem;
  font-weight: 600;
  padding: 1px 8px;
  border-radius: 99px;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

.timeline-tag.up {
  color: var(--emerald-light);
  background: rgba(45, 138, 110, 0.1);
  border: 1px solid rgba(45, 138, 110, 0.3);
}

.timeline-tag.down {
  color: var(--ruby-light);
  background: rgba(192, 64, 80, 0.1);
  border: 1px solid rgba(192, 64, 80, 0.3);
}
</style>
