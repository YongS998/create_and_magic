<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { NLayout, NLayoutHeader, NLayoutContent, NMenu, NConfigProvider, NMessageProvider, NButton, NSpace, zhCN, dateZhCN } from 'naive-ui'
import request from './utils/request'

const router = useRouter()
const route = useRoute()

const username = ref(localStorage.getItem('username') || '')

const isLoggedIn = computed(() => !!localStorage.getItem('token'))

const showLayout = computed(() => route.path !== '/login')

const menuOptions = [
  {
    label: '首页',
    key: '/'
  },
  {
    label: '记账',
    key: '/record'
  },
  {
    label: '历史记录',
    key: '/history'
  },
  {
    label: '游戏目标',
    key: '/goal'
  },
  {
    label: '传说任务',
    key: '/legendary'
  },
  {
    label: '宠物之心',
    key: '/pet-heart'
  },
  {
    label: '熔炉工厂',
    key: 'furnace',
    children: [
      {
        label: '熔炉分类',
        key: '/furnace-category'
      },
      {
        label: '熔炉时间',
        key: '/furnace-record'
      }
    ]
  }
]

const activeKey = ref(route.path)

watch(() => route.path, (path) => {
  activeKey.value = path
  if (path !== '/login') {
    username.value = localStorage.getItem('username') || ''
  }
})

const handleMenuSelect = (key: string) => {
  activeKey.value = key
  router.push(key)
}

const handleLogout = async () => {
  try {
    await request.post('/auth/logout')
  } catch (e) {
    // ignore
  }
  localStorage.removeItem('token')
  localStorage.removeItem('username')
  localStorage.removeItem('userId')
  username.value = ''
  router.push('/login')
}
</script>

<template>
  <NConfigProvider :locale="zhCN" :date-locale="dateZhCN">
    <NMessageProvider>
      <NLayout v-if="!showLayout" style="min-height: 100vh">
        <NLayoutContent>
          <RouterView />
        </NLayoutContent>
      </NLayout>
      <NLayout v-else style="min-height: 100vh">
        <NLayoutHeader bordered style="padding: 16px 24px; display: flex; align-items: center; justify-content: space-between">
          <NMenu
            v-model:value="activeKey"
            mode="horizontal"
            :options="menuOptions"
            @update:value="handleMenuSelect"
            style="flex: 1"
          />
          <NSpace align="center" :size="16">
            <span>{{ username }}</span>
            <NButton quaternary @click="handleLogout">退出登录</NButton>
          </NSpace>
        </NLayoutHeader>
        <NLayoutContent style="padding: 24px">
          <RouterView />
        </NLayoutContent>
      </NLayout>
    </NMessageProvider>
  </NConfigProvider>
</template>

<style scoped>
</style>
