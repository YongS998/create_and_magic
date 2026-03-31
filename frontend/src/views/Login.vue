<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { NCard, NForm, NFormItem, NInput, NButton, NTabs, NTabPane } from 'naive-ui'
import { useMessage } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()
const router = useRouter()
const activeTab = ref('login')
const loginFormRef = ref()
const registerFormRef = ref()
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

const loginRules = {
  username: { required: true, message: '请输入用户名', trigger: 'blur' },
  password: { required: true, message: '请输入密码', trigger: 'blur' }
}

const registerRules = {
  username: { required: true, message: '请输入用户名', trigger: 'blur' },
  password: { required: true, message: '请输入密码', trigger: 'blur' },
  confirmPassword: { required: true, message: '请确认密码', trigger: 'blur' }
}

const handleLogin = async () => {
  try {
    await loginFormRef.value?.validate()
    loading.value = true
    const response = await request.post('/auth/login', loginForm.value)
    localStorage.setItem('token', response.token)
    localStorage.setItem('username', response.username)
    localStorage.setItem('userId', response.userId)
    window.dispatchEvent(new Event('storage'))
    message.success('登录成功')
    router.push('/')
  } catch (error: any) {
    if (error?.errors) return
    const msg = error?.response?.data?.message || '登录失败'
    message.error(msg)
  } finally {
    loading.value = false
  }
}

const handleRegister = async () => {
  try {
    await registerFormRef.value?.validate()
    if (registerForm.value.password !== registerForm.value.confirmPassword) {
      message.error('两次密码不一致')
      return
    }
    loading.value = true
    const response = await request.post('/auth/register', {
      username: registerForm.value.username,
      password: registerForm.value.password
    })
    localStorage.setItem('token', response.token)
    localStorage.setItem('username', response.username)
    localStorage.setItem('userId', response.userId)
    window.dispatchEvent(new Event('storage'))
    message.success('注册成功')
    router.push('/')
  } catch (error: any) {
    if (error?.errors) return
    const msg = error?.response?.data?.message || '注册失败'
    message.error(msg)
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div style="display: flex; justify-content: center; align-items: center; min-height: 100vh; background: #f0f2f5">
    <NCard style="width: 400px" title="金币记账">
      <NTabs v-model:value="activeTab" type="segment" animated>
        <NTabPane name="login" tab="登录">
          <NForm ref="loginFormRef" :model="loginForm" :rules="loginRules" label-placement="left" label-width="80">
            <NFormItem label="用户名" path="username">
              <NInput v-model:value="loginForm.username" placeholder="请输入用户名" />
            </NFormItem>
            <NFormItem label="密码" path="password">
              <NInput v-model:value="loginForm.password" type="password" placeholder="请输入密码" show-password-on="click" />
            </NFormItem>
            <NFormItem>
              <NButton type="primary" @click="handleLogin" :loading="loading" block>登录</NButton>
            </NFormItem>
          </NForm>
        </NTabPane>
        <NTabPane name="register" tab="注册">
          <NForm ref="registerFormRef" :model="registerForm" :rules="registerRules" label-placement="left" label-width="80">
            <NFormItem label="用户名" path="username">
              <NInput v-model:value="registerForm.username" placeholder="请输入用户名" />
            </NFormItem>
            <NFormItem label="密码" path="password">
              <NInput v-model:value="registerForm.password" type="password" placeholder="请输入密码" show-password-on="click" />
            </NFormItem>
            <NFormItem label="确认密码" path="confirmPassword">
              <NInput v-model:value="registerForm.confirmPassword" type="password" placeholder="请再次输入密码" show-password-on="click" />
            </NFormItem>
            <NFormItem>
              <NButton type="primary" @click="handleRegister" :loading="loading" block>注册</NButton>
            </NFormItem>
          </NForm>
        </NTabPane>
      </NTabs>
    </NCard>
  </div>
</template>

<style scoped>
</style>
