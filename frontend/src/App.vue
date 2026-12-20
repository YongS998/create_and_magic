<script setup lang="ts">
import { ref, computed, watch, onMounted, onBeforeUnmount } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { darkTheme, NConfigProvider, NMessageProvider, NModal } from 'naive-ui'
import { zhCN, dateZhCN } from 'naive-ui'
import ModuleSettings from './views/ModuleSettings.vue'
import request from './utils/request'

const router = useRouter()
const route = useRoute()

const username = ref(localStorage.getItem('username') || '')
const sidebarCollapsed = ref(false)
const showSettingsModal = ref(false)

const STORAGE_KEY = 'theme-preference'
const theme = ref<'dark' | 'light'>(
  (localStorage.getItem(STORAGE_KEY) as 'dark' | 'light') || 'dark'
)
const naiveTheme = computed(() => theme.value === 'dark' ? darkTheme : null)

function setThemeAttribute(t: 'dark' | 'light') {
  document.documentElement.setAttribute('data-theme', t)
  const meta = document.querySelector('meta[name="theme-color"]')
  if (meta) meta.setAttribute('content', t === 'dark' ? '#0c0e1a' : '#f5f0e8')
}

function toggleTheme() {
  const newTheme = theme.value === 'dark' ? 'light' : 'dark'
  theme.value = newTheme
  localStorage.setItem(STORAGE_KEY, newTheme)
  setThemeAttribute(newTheme)
}

setThemeAttribute(theme.value)

const showLayout = computed(() => route.path !== '/login')

interface NavItem {
  label: string
  icon: string
  key: string
  moduleCode?: string
}

interface NavGroup {
  label: string
  items: NavItem[]
}

const navGroups: NavGroup[] = [
  {
    label: '概览',
    items: [
      { label: '首页', icon: '◈', key: '/' },
      { label: '记账', icon: '◎', key: '/record', moduleCode: 'coin_record' },
      { label: '历史记录', icon: '◉', key: '/history', moduleCode: 'coin_record' },
      { label: '便签本', icon: '✎', key: '/note' }
    ]
  },
  {
    label: '游戏进度',
    items: [
      { label: '游戏目标', icon: '◆', key: '/goal', moduleCode: 'game_goal' },
      { label: '传说任务', icon: '◇', key: '/legendary', moduleCode: 'legendary_quest' },
      { label: '宠物之心', icon: '♥', key: '/pet-heart', moduleCode: 'pet_heart' },
      { label: '角色管理', icon: '♢', key: '/character', moduleCode: 'character' }
    ]
  },
  {
    label: '熔炉工坊',
    items: [
      { label: '熔炉分类', icon: '▣', key: '/furnace-category', moduleCode: 'furnace' },
      { label: '熔炉时间', icon: '▤', key: '/furnace-record', moduleCode: 'furnace' }
    ]
  },
  {
    label: '钓鱼机器人',
    items: [
      { label: '诱饵球配方', icon: '▥', key: '/fishing-bait-recipe', moduleCode: 'fishing_robot' },
      { label: '机器人位置', icon: '▦', key: '/fishing-robot-position', moduleCode: 'fishing_robot' },
      { label: '钓鱼记录', icon: '▧', key: '/fishing-robot-record', moduleCode: 'fishing_robot' }
    ]
  },
  {
    label: '战斗复盘',
    items: [
      { label: '错误记录', icon: '⚔', key: '/combat-mistake' }
    ]
  }
]

const moduleConfigMap = ref<Map<string, { isReadable: number; isWritable: number }>>(new Map())
const configLoaded = ref(false)

async function loadModuleConfigs() {
  if (!localStorage.getItem('token')) {
    configLoaded.value = true
    return
  }
  try {
    const res = await request.get('/user/config/list')
    const map = new Map<string, { isReadable: number; isWritable: number }>()
    if (Array.isArray(res)) {
      res.forEach((item: { moduleCode: string; isReadable: number; isWritable: number }) => {
        map.set(item.moduleCode, { isReadable: item.isReadable, isWritable: item.isWritable })
      })
    }
    moduleConfigMap.value = map
  } catch (e) {
    console.error('加载模块配置失败:', e)
  } finally {
    configLoaded.value = true
  }
}

function isItemEnabled(item: NavItem): boolean {
  if (!item.moduleCode) return true
  const config = moduleConfigMap.value.get(item.moduleCode)
  if (!config) return true
  return config.isReadable === 1 || config.isWritable === 1
}

const filteredNavGroups = computed(() => {
  return navGroups.map(group => ({
    ...group,
    items: group.items.filter(isItemEnabled)
  })).filter(group => group.items.length > 0)
})

const activeKey = ref(route.path)

watch(() => route.path, (path) => {
  activeKey.value = path
  if (path !== '/login') {
    username.value = localStorage.getItem('username') || ''
  }
})

const handleNavClick = (key: string) => {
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
  moduleConfigMap.value = new Map()
  configLoaded.value = false
  router.push('/login')
}

function onSettingsSaved() {
  showSettingsModal.value = false
  loadModuleConfigs()
}

function handleApiError(event: Event) {
  const detail = (event as CustomEvent).detail
  if (detail?.status === 403) {
    console.warn('权限拒绝:', detail.message)
  }
}

onMounted(() => {
  if (localStorage.getItem('token')) {
    loadModuleConfigs()
  }
  window.addEventListener('api-error', handleApiError)
})

onBeforeUnmount(() => {
  window.removeEventListener('api-error', handleApiError)
})
</script>

<template>
  <NConfigProvider :locale="zhCN" :date-locale="dateZhCN" :theme="naiveTheme">
    <NMessageProvider>
      <!-- Login page - no shell -->
      <div v-if="!showLayout" class="login-shell">
        <RouterView />
      </div>

      <!-- Main app shell -->
      <div v-else class="app-shell">
        <!-- Sidebar -->
        <aside class="sidebar" :class="{ collapsed: sidebarCollapsed }">
          <div class="sidebar__header">
            <div class="sidebar__logo" @click="router.push('/')">
              <span class="sidebar__logo-icon">✦</span>
              <span class="sidebar__logo-text" v-show="!sidebarCollapsed">魔法手札</span>
            </div>
            <button class="sidebar__toggle" @click="sidebarCollapsed = !sidebarCollapsed">
              {{ sidebarCollapsed ? '▶' : '◀' }}
            </button>
          </div>

          <nav class="sidebar__nav">
            <!-- Loading state -->
            <div v-if="!configLoaded" class="nav-loading">
              <div class="nav-loading__spinner"></div>
              <span v-show="!sidebarCollapsed" class="nav-loading__text">加载中...</span>
            </div>
            <!-- Filtered navigation groups -->
            <template v-else>
              <div v-for="group in filteredNavGroups" :key="group.label" class="nav-group">
                <div class="nav-group__label" v-show="!sidebarCollapsed">{{ group.label }}</div>
                <div
                  v-for="item in group.items"
                  :key="item.key"
                  class="nav-item"
                  :class="{ active: activeKey === item.key }"
                  @click="handleNavClick(item.key)"
                >
                  <span class="nav-item__icon">{{ item.icon }}</span>
                  <span class="nav-item__label" v-show="!sidebarCollapsed">{{ item.label }}</span>
                </div>
              </div>
            </template>
          </nav>

          <div class="sidebar__footer" v-show="!sidebarCollapsed">
            <div class="sidebar__user">
              <span class="sidebar__user-icon">◈</span>
              <span class="sidebar__user-name">{{ username }}</span>
            </div>
            <div class="sidebar__footer-actions">
              <button class="sidebar__settings-btn" @click="showSettingsModal = true" title="菜单设置">
                ⚙
              </button>
              <button class="sidebar__theme-btn" @click="toggleTheme" :title="theme === 'dark' ? '切换亮色主题' : '切换暗色主题'">
                {{ theme === 'dark' ? '☀' : '☾' }}
              </button>
              <button class="sidebar__logout" @click="handleLogout">退出</button>
            </div>
          </div>

          <!-- Collapsed footer -->
          <div class="sidebar__footer" v-show="sidebarCollapsed" style="flex-direction: column; gap: 6px;">
            <button class="sidebar__theme-btn" @click="showSettingsModal = true" title="菜单设置">⚙</button>
            <button class="sidebar__theme-btn" @click="toggleTheme" :title="theme === 'dark' ? '切换亮色主题' : '切换暗色主题'">
              {{ theme === 'dark' ? '☀' : '☾' }}
            </button>
            <button class="sidebar__logout" @click="handleLogout">⎋</button>
          </div>
        </aside>

        <!-- Main content -->
        <main class="main-content">
          <RouterView />
        </main>

        <!-- Settings Modal -->
        <NModal
          v-model:show="showSettingsModal"
          preset="card"
          title="菜单设置"
          style="width: 500px"
          :mask-closable="false"
        >
          <ModuleSettings 
            @saved="onSettingsSaved"
            @cancel="showSettingsModal = false"
          />
        </NModal>
      </div>
    </NMessageProvider>
  </NConfigProvider>
</template>

<style>
/* ---- App Shell ---- */
.app-shell {
  display: flex;
  min-height: 100vh;
  position: relative;
  z-index: 1;
  width: 100%;
}

/* ---- Sidebar ---- */
.sidebar {
  width: var(--sidebar-width);
  min-width: var(--sidebar-width);
  background: linear-gradient(180deg, #0d0f1e 0%, #0a0c18 100%);
  border-right: 1px solid var(--border-subtle);
  display: flex;
  flex-direction: column;
  transition: width 0.3s, min-width 0.3s;
  position: fixed;
  top: 0;
  left: 0;
  bottom: 0;
  z-index: 100;
  overflow-y: auto;
  overflow-x: hidden;
}

.sidebar.collapsed {
  width: 60px;
  min-width: 60px;
}

.sidebar__header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 16px 16px;
  border-bottom: 1px solid var(--border-subtle);
}

.sidebar__logo {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  user-select: none;
}

.sidebar__logo-icon {
  font-size: 1.4rem;
  color: var(--gold);
  text-shadow: 0 0 12px rgba(201, 168, 76, 0.4);
  animation: glowPulse 3s ease-in-out infinite;
}

@keyframes glowPulse {
  0%, 100% { text-shadow: 0 0 8px rgba(201, 168, 76, 0.3); }
  50% { text-shadow: 0 0 20px rgba(201, 168, 76, 0.6); }
}

.sidebar__logo-text {
  font-family: var(--font-display);
  font-size: 0.95rem;
  font-weight: 700;
  color: var(--text-gold);
  letter-spacing: 0.1em;
}

.sidebar__toggle {
  background: none;
  border: 1px solid var(--border-subtle);
  color: var(--text-muted);
  cursor: pointer;
  padding: 2px 6px;
  border-radius: var(--radius-sm);
  font-size: 0.7rem;
  transition: all 0.2s;
}

.sidebar__toggle:hover {
  color: var(--gold);
  border-color: var(--border-gold-dim);
}

/* ---- Navigation ---- */
.sidebar__nav {
  flex: 1;
  padding: 12px 0;
}

.nav-group {
  margin-bottom: 8px;
}

.nav-group__label {
  font-family: var(--font-display);
  font-size: 0.65rem;
  font-weight: 600;
  color: var(--text-muted);
  text-transform: uppercase;
  letter-spacing: 0.12em;
  padding: 8px 20px 4px;
}

.nav-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 16px;
  margin: 2px 8px;
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: all 0.2s;
  color: var(--text-secondary);
  position: relative;
}

.nav-item:hover {
  color: var(--text-gold);
  background: rgba(201, 168, 76, 0.06);
}

.nav-item.active {
  color: var(--text-gold-bright);
  background: rgba(201, 168, 76, 0.1);
  border: 1px solid var(--border-gold-glow);
}

.nav-item.active::before {
  content: '';
  position: absolute;
  left: -1px;
  top: 50%;
  transform: translateY(-50%);
  width: 3px;
  height: 20px;
  background: var(--gold);
  border-radius: 0 2px 2px 0;
  box-shadow: 0 0 8px rgba(201, 168, 76, 0.5);
}

.nav-item__icon {
  font-size: 1rem;
  width: 24px;
  text-align: center;
}

.nav-item__label {
  font-size: 0.85rem;
  font-weight: 500;
  white-space: nowrap;
}

/* ---- Sidebar Footer ---- */
.sidebar__footer {
  padding: 12px 16px;
  border-top: 1px solid var(--border-subtle);
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.sidebar__user {
  display: flex;
  align-items: center;
  gap: 8px;
  min-width: 0;
}

.sidebar__user-icon {
  color: var(--gold);
  font-size: 0.85rem;
}

.sidebar__user-name {
  font-size: 0.8rem;
  color: var(--text-secondary);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.sidebar__footer-actions {
  display: flex;
  align-items: center;
  gap: 6px;
}

.sidebar__theme-btn {
  background: none;
  border: 1px solid var(--border-subtle);
  color: var(--gold);
  cursor: pointer;
  padding: 2px 8px;
  border-radius: var(--radius-sm);
  font-size: 0.9rem;
  transition: all 0.3s;
  line-height: 1.4;
}

.sidebar__theme-btn:hover {
  border-color: var(--border-gold-dim);
  transform: scale(1.1);
}

.sidebar__settings-btn {
  background: none;
  border: 1px solid var(--border-subtle);
  color: var(--text-muted);
  cursor: pointer;
  padding: 2px 8px;
  border-radius: var(--radius-sm);
  font-size: 0.85rem;
  transition: all 0.3s;
}

.sidebar__settings-btn:hover {
  color: var(--gold);
  border-color: var(--border-gold-dim);
  transform: scale(1.1);
}

.sidebar__logout {
  background: none;
  border: 1px solid var(--border-subtle);
  color: var(--text-muted);
  cursor: pointer;
  padding: 3px 10px;
  border-radius: var(--radius-sm);
  font-size: 0.7rem;
  transition: all 0.2s;
  font-family: var(--font-display);
  letter-spacing: 0.05em;
}

.sidebar__logout:hover {
  color: var(--ruby-light);
  border-color: rgba(192, 64, 80, 0.4);
}

/* ---- Main Content ---- */
.main-content {
  flex: 1;
  margin-left: var(--sidebar-width);
  padding: 0;
  min-height: 100vh;
  height: 100vh;
  overflow-y: auto;
  background: var(--bg-main);
  transition: margin-left 0.3s;
}

.sidebar.collapsed + .main-content {
  margin-left: 60px;
}

/* ---- Page Transition ---- */
.page-fade-enter-active,
.page-fade-leave-active {
  transition: opacity 0.25s ease, transform 0.25s ease;
}
.page-fade-enter-from {
  opacity: 0;
  transform: translateY(10px);
}
.page-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}

/* ---- Login Shell ---- */
.login-shell {
  min-height: 100vh;
  position: relative;
  z-index: 1;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* ---- Nav Loading ---- */
.nav-loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 10px;
  padding: 40px 20px;
  color: var(--text-muted);
}

.nav-loading__spinner {
  width: 24px;
  height: 24px;
  border: 2px solid var(--border-subtle);
  border-top-color: var(--gold);
  border-radius: 50%;
  animation: spin 0.8s linear infinite;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}

.nav-loading__text {
  font-size: 0.75rem;
  letter-spacing: 0.1em;
}

/* ---- Responsive ---- */
@media (max-width: 768px) {
  .sidebar {
    width: 60px;
    min-width: 60px;
  }
  .sidebar .sidebar__logo-text,
  .sidebar .nav-item__label,
  .sidebar .nav-group__label,
  .sidebar .sidebar__user-name {
    display: none !important;
  }
  .sidebar .sidebar__toggle {
    display: none;
  }
  .main-content {
    margin-left: 60px;
  }
}
</style>
