<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useMessage } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()
const router = useRouter()
const loading = ref(false)
const balance = ref<number | null>(null)

const handleSubmit = async () => {
  if (balance.value === null || balance.value < 0) {
    message.warning('请输入今日总金币数量')
    return
  }
  loading.value = true
  try {
    await request.post('/record/add', { balance: balance.value })
    message.success('✨ 记账成功')
    balance.value = null
    router.push('/')
  } catch (error: any) {
    console.error('记账失败:', error)
    message.error('记账失败')
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">◎</div>
        <div>
          <div class="magic-page-header__title">记 账</div>
          <div class="magic-page-header__subtitle">记录每日金币收支</div>
        </div>
      </div>
    </div>

    <div class="record-container">
      <div class="record-grimoire">
        <div class="record-grimoire__deco top">◇ ◇ ◇</div>

        <div class="record-icon">◎</div>
        <h2 class="record-heading">今日金币</h2>
        <p class="record-desc">输入你今天的总金币数量，系统将自动计算变化</p>

        <div class="record-input-group">
          <span class="record-input-coin">✦</span>
          <input
            v-model="balance"
            type="number"
            class="record-input"
            placeholder="输入金币数量..."
            min="0"
            @keyup.enter="handleSubmit"
          />
        </div>

        <button class="record-submit" :disabled="loading" @click="handleSubmit">
          <span v-if="loading" class="loading-spinner"></span>
          <span v-else>✦ 记录今日财富</span>
        </button>

        <div class="record-grimoire__deco bottom">◇ ◇ ◇</div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.record-container {
  display: flex;
  justify-content: center;
  padding-top: 40px;
}

.record-grimoire {
  width: 420px;
  max-width: 100%;
  background: linear-gradient(135deg, var(--bg-card), var(--bg-elevated));
  border: 1px solid var(--border-gold-dim);
  border-radius: var(--radius-xl);
  padding: 48px 36px;
  text-align: center;
  position: relative;
  box-shadow: var(--shadow-card);
}

.record-grimoire__deco {
  position: absolute;
  left: 0;
  right: 0;
  font-size: 0.6rem;
  letter-spacing: 12px;
  color: var(--border-gold-dim);
  opacity: 0.5;
}

.record-grimoire__deco.top { top: 16px; }
.record-grimoire__deco.bottom { bottom: 16px; }

.record-icon {
  font-size: 2.5rem;
  color: var(--gold);
  text-shadow: 0 0 20px rgba(201, 168, 76, 0.3);
  margin-bottom: 12px;
}

.record-heading {
  font-family: var(--font-display);
  font-size: 1.2rem;
  font-weight: 600;
  color: var(--text-gold-bright);
  letter-spacing: 0.1em;
  margin-bottom: 8px;
}

.record-desc {
  font-size: 0.8rem;
  color: var(--text-muted);
  margin-bottom: 28px;
  line-height: 1.5;
}

.record-input-group {
  display: flex;
  align-items: center;
  background: rgba(255, 255, 255, 0.04);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-lg);
  overflow: hidden;
  transition: all 0.3s;
  margin-bottom: 20px;
}

.record-input-group:focus-within {
  border-color: var(--border-gold-dim);
  box-shadow: 0 0 20px rgba(201, 168, 76, 0.1);
  background: rgba(255, 255, 255, 0.06);
}

.record-input-coin {
  padding: 0 16px;
  font-size: 1.2rem;
  color: var(--gold);
}

.record-input {
  flex: 1;
  background: transparent;
  border: none;
  outline: none;
  padding: 16px 16px 16px 0;
  color: var(--text-primary);
  font-family: var(--font-display);
  font-size: 1.5rem;
  font-weight: 600;
}

.record-input::placeholder {
  color: var(--text-muted);
  font-weight: 400;
  font-size: 0.95rem;
}

/* Hide number input arrows */
.record-input::-webkit-outer-spin-button,
.record-input::-webkit-inner-spin-button {
  -webkit-appearance: none;
  margin: 0;
}
.record-input[type="number"] {
  -moz-appearance: textfield;
}

.record-submit {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  width: 100%;
  padding: 14px;
  background: linear-gradient(135deg, var(--gold-dark), var(--gold));
  border: none;
  border-radius: var(--radius-md);
  color: var(--bg-deep);
  font-family: var(--font-display);
  font-size: 0.85rem;
  font-weight: 700;
  letter-spacing: 0.08em;
  cursor: pointer;
  transition: all 0.3s;
  text-transform: uppercase;
}

.record-submit:hover:not(:disabled) {
  background: linear-gradient(135deg, var(--gold), var(--gold-light));
  box-shadow: 0 0 30px rgba(201, 168, 76, 0.25);
  transform: translateY(-1px);
}

.record-submit:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.loading-spinner {
  display: inline-block;
  width: 18px;
  height: 18px;
  border: 2px solid rgba(0, 0, 0, 0.2);
  border-top-color: var(--bg-deep);
  border-radius: 50%;
  animation: spin 0.6s linear infinite;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}
</style>
