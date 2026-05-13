<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useMessage } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()
const router = useRouter()
const activeTab = ref<'login' | 'register'>('login')
const loading = ref(false)

const loginForm = ref({
  username: '沉眠之海',
  password: 'tthszyyzqs'
})

const registerForm = ref({
  username: '',
  password: '',
  confirmPassword: ''
})

const handleLogin = async () => {
  if (!loginForm.value.username.trim() || !loginForm.value.password.trim()) {
    message.warning('请输入用户名和密码')
    return
  }
  loading.value = true
  try {
    const response = await request.post('/auth/login', loginForm.value)
    localStorage.setItem('token', response.token)
    localStorage.setItem('username', response.username)
    localStorage.setItem('userId', response.userId)
    window.dispatchEvent(new Event('storage'))
    message.success('欢迎回来，' + response.username)
    router.push('/')
  } catch (error: any) {
    const msg = error?.response?.data?.message || '登录失败'
    message.error(msg)
  } finally {
    loading.value = false
  }
}

const handleRegister = async () => {
  if (!registerForm.value.username.trim() || !registerForm.value.password.trim()) {
    message.warning('请填写完整信息')
    return
  }
  if (registerForm.value.password !== registerForm.value.confirmPassword) {
    message.error('两次密码不一致')
    return
  }
  loading.value = true
  try {
    const response = await request.post('/auth/register', {
      username: registerForm.value.username,
      password: registerForm.value.password
    })
    localStorage.setItem('token', response.token)
    localStorage.setItem('username', response.username)
    localStorage.setItem('userId', response.userId)
    window.dispatchEvent(new Event('storage'))
    message.success('欢迎加入，' + response.username)
    router.push('/')
  } catch (error: any) {
    const msg = error?.response?.data?.message || '注册失败'
    message.error(msg)
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div class="login-container">
    <!-- Decorative floating particles -->
    <div class="login-particles">
      <span v-for="i in 12" :key="i" class="particle" :style="{
        left: Math.random() * 100 + '%',
        animationDelay: Math.random() * 8 + 's',
        animationDuration: (4 + Math.random() * 6) + 's'
      }" />
    </div>

    <div class="login-grimoire">
      <!-- Grimoire top ornament -->
      <div class="grimoire-ornament top">
        <span class="ornament-line"></span>
        <span class="ornament-diamond">◇</span>
        <span class="ornament-line"></span>
      </div>

      <!-- Title -->
      <div class="login-title">
        <div class="login-title__icon">✦</div>
        <h1 class="login-title__text">魔法手札</h1>
        <p class="login-title__sub">创造与魔法 · 冒险日志</p>
      </div>

      <!-- Tab Switcher -->
      <div class="login-tabs">
        <button
          class="login-tab"
          :class="{ active: activeTab === 'login' }"
          @click="activeTab = 'login'"
        >登录</button>
        <button
          class="login-tab"
          :class="{ active: activeTab === 'register' }"
          @click="activeTab = 'register'"
        >注册</button>
      </div>

      <!-- Login Form -->
      <form v-if="activeTab === 'login'" class="login-form" @submit.prevent="handleLogin">
        <div class="form-field">
          <label class="form-field__label">用户名</label>
          <div class="form-field__input-wrapper">
            <span class="form-field__icon">◈</span>
            <input
              v-model="loginForm.username"
              class="form-field__input"
              placeholder="输入你的名字..."
              autocomplete="username"
            />
          </div>
        </div>
        <div class="form-field">
          <label class="form-field__label">密码</label>
          <div class="form-field__input-wrapper">
            <span class="form-field__icon">◉</span>
            <input
              v-model="loginForm.password"
              type="password"
              class="form-field__input"
              placeholder="输入密语..."
              autocomplete="current-password"
            />
          </div>
        </div>
        <button type="submit" class="login-submit" :disabled="loading">
          <span v-if="loading" class="loading-spinner"></span>
          <span v-else>进入世界</span>
        </button>
      </form>

      <!-- Register Form -->
      <form v-else class="login-form" @submit.prevent="handleRegister">
        <div class="form-field">
          <label class="form-field__label">用户名</label>
          <div class="form-field__input-wrapper">
            <span class="form-field__icon">◈</span>
            <input
              v-model="registerForm.username"
              class="form-field__input"
              placeholder="取个名字吧..."
            />
          </div>
        </div>
        <div class="form-field">
          <label class="form-field__label">密码</label>
          <div class="form-field__input-wrapper">
            <span class="form-field__icon">◉</span>
            <input
              v-model="registerForm.password"
              type="password"
              class="form-field__input"
              placeholder="设置密语..."
            />
          </div>
        </div>
        <div class="form-field">
          <label class="form-field__label">确认密码</label>
          <div class="form-field__input-wrapper">
            <span class="form-field__icon">◎</span>
            <input
              v-model="registerForm.confirmPassword"
              type="password"
              class="form-field__input"
              placeholder="再次输入密语..."
            />
          </div>
        </div>
        <button type="submit" class="login-submit" :disabled="loading">
          <span v-if="loading" class="loading-spinner"></span>
          <span v-else>注册启程</span>
        </button>
      </form>

      <!-- Grimoire bottom ornament -->
      <div class="grimoire-ornament bottom">
        <span class="ornament-line"></span>
        <span class="ornament-diamond">◇</span>
        <span class="ornament-line"></span>
      </div>
    </div>
  </div>
</template>

<style scoped>
.login-container {
  position: relative;
  width: 100%;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

/* Floating particles */
.login-particles {
  position: absolute;
  inset: 0;
  pointer-events: none;
}

.particle {
  position: absolute;
  bottom: -10px;
  width: 4px;
  height: 4px;
  background: var(--gold);
  border-radius: 50%;
  opacity: 0;
  animation: floatUp linear infinite;
}

@keyframes floatUp {
  0% {
    opacity: 0;
    transform: translateY(0) scale(0);
  }
  20% {
    opacity: 0.6;
  }
  80% {
    opacity: 0.3;
  }
  100% {
    opacity: 0;
    transform: translateY(-100vh) scale(1);
  }
}

/* Grimoire Card */
.login-grimoire {
  width: 400px;
  max-width: 90vw;
  background: linear-gradient(135deg, var(--bg-card), var(--bg-elevated));
  border: 1px solid var(--border-gold-dim);
  border-radius: var(--radius-xl);
  padding: 40px 36px;
  position: relative;
  box-shadow: var(--shadow-strong);
  backdrop-filter: blur(20px);
}

.grimoire-ornament {
  display: flex;
  align-items: center;
  gap: 12px;
  position: absolute;
  left: 36px;
  right: 36px;
}

.grimoire-ornament.top {
  top: 16px;
}

.grimoire-ornament.bottom {
  bottom: 16px;
}

.ornament-line {
  flex: 1;
  height: 1px;
  background: linear-gradient(90deg, transparent, var(--border-gold-dim), transparent);
}

.ornament-diamond {
  color: var(--gold);
  font-size: 0.6rem;
  opacity: 0.6;
}

/* Title */
.login-title {
  text-align: center;
  margin-bottom: 32px;
}

.login-title__icon {
  font-size: 2rem;
  color: var(--gold);
  text-shadow: 0 0 20px rgba(201, 168, 76, 0.4);
  animation: glowPulse 3s ease-in-out infinite;
}

@keyframes glowPulse {
  0%, 100% { text-shadow: 0 0 12px rgba(201, 168, 76, 0.3); }
  50% { text-shadow: 0 0 30px rgba(201, 168, 76, 0.6); }
}

.login-title__text {
  font-family: var(--font-display);
  font-size: 1.8rem;
  font-weight: 700;
  color: var(--text-gold-bright);
  letter-spacing: 0.15em;
  margin: 8px 0 4px;
}

.login-title__sub {
  font-family: var(--font-display);
  font-size: 0.75rem;
  color: var(--text-muted);
  letter-spacing: 0.1em;
}

/* Tabs */
.login-tabs {
  display: flex;
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  overflow: hidden;
  margin-bottom: 24px;
}

.login-tab {
  flex: 1;
  padding: 10px;
  background: transparent;
  border: none;
  color: var(--text-muted);
  font-family: var(--font-display);
  font-size: 0.8rem;
  letter-spacing: 0.08em;
  cursor: pointer;
  transition: all 0.3s;
}

.login-tab.active {
  background: rgba(201, 168, 76, 0.12);
  color: var(--text-gold);
}

.login-tab:not(.active):hover {
  color: var(--text-secondary);
  background: rgba(255, 255, 255, 0.03);
}

/* Form */
.login-form {
  display: flex;
  flex-direction: column;
  gap: 18px;
}

.form-field__label {
  display: block;
  font-family: var(--font-display);
  font-size: 0.7rem;
  font-weight: 600;
  color: var(--text-secondary);
  letter-spacing: 0.1em;
  text-transform: uppercase;
  margin-bottom: 6px;
}

.form-field__input-wrapper {
  display: flex;
  align-items: center;
  background: rgba(255, 255, 255, 0.04);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  transition: all 0.3s;
  overflow: hidden;
}

.form-field__input-wrapper:focus-within {
  border-color: var(--border-gold-dim);
  box-shadow: 0 0 16px rgba(201, 168, 76, 0.1);
  background: rgba(255, 255, 255, 0.06);
}

.form-field__icon {
  padding: 0 12px;
  color: var(--text-muted);
  font-size: 0.85rem;
}

.form-field__input {
  flex: 1;
  background: transparent;
  border: none;
  outline: none;
  padding: 10px 12px 10px 0;
  color: var(--text-primary);
  font-size: 0.9rem;
  font-family: var(--font-sans);
}

.form-field__input::placeholder {
  color: var(--text-muted);
}

.login-submit {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  width: 100%;
  padding: 12px;
  margin-top: 4px;
  background: linear-gradient(135deg, var(--gold-dark), var(--gold));
  border: none;
  border-radius: var(--radius-md);
  color: var(--bg-deep);
  font-family: var(--font-display);
  font-size: 0.85rem;
  font-weight: 700;
  letter-spacing: 0.1em;
  cursor: pointer;
  transition: all 0.3s;
  text-transform: uppercase;
}

.login-submit:hover:not(:disabled) {
  background: linear-gradient(135deg, var(--gold), var(--gold-light));
  box-shadow: 0 0 30px rgba(201, 168, 76, 0.3);
  transform: translateY(-1px);
}

.login-submit:disabled {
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
