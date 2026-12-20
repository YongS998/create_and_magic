import { createRouter, createWebHistory } from 'vue-router'
import type { RouteRecordRaw } from 'vue-router'

interface RouteMeta {
  requiresAuth: boolean
  moduleCode?: string
}

const routes: RouteRecordRaw[] = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('../views/Login.vue'),
    meta: { requiresAuth: false }
  },
  {
    path: '/',
    name: 'Home',
    component: () => import('../views/Home.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/record',
    name: 'Record',
    component: () => import('../views/Record.vue'),
    meta: { requiresAuth: true, moduleCode: 'coin_record' }
  },
  {
    path: '/history',
    name: 'History',
    component: () => import('../views/History.vue'),
    meta: { requiresAuth: true, moduleCode: 'coin_record' }
  },
  {
    path: '/goal',
    name: 'Goal',
    component: () => import('../views/Goal.vue'),
    meta: { requiresAuth: true, moduleCode: 'game_goal' }
  },
  {
    path: '/legendary',
    name: 'Legendary',
    component: () => import('../views/Legendary.vue'),
    meta: { requiresAuth: true, moduleCode: 'legendary_quest' }
  },
  {
    path: '/pet-heart',
    name: 'PetHeart',
    component: () => import('../views/PetHeart.vue'),
    meta: { requiresAuth: true, moduleCode: 'pet_heart' }
  },
  {
    path: '/furnace-category',
    name: 'FurnaceCategory',
    component: () => import('../views/FurnaceCategory.vue'),
    meta: { requiresAuth: true, moduleCode: 'furnace' }
  },
  {
    path: '/furnace-record',
    name: 'FurnaceRecord',
    component: () => import('../views/FurnaceRecord.vue'),
    meta: { requiresAuth: true, moduleCode: 'furnace' }
  },
  {
    path: '/character',
    name: 'Character',
    component: () => import('../views/Character.vue'),
    meta: { requiresAuth: true, moduleCode: 'character' }
  },
  {
    path: '/fishing-bait-recipe',
    name: 'FishingBaitRecipe',
    component: () => import('../views/FishingRobotBaitRecipe.vue'),
    meta: { requiresAuth: true, moduleCode: 'fishing_robot' }
  },
  {
    path: '/fishing-robot-position',
    name: 'FishingRobotPosition',
    component: () => import('../views/FishingRobotPosition.vue'),
    meta: { requiresAuth: true, moduleCode: 'fishing_robot' }
  },
  {
    path: '/fishing-robot-record',
    name: 'FishingRobotRecord',
    component: () => import('../views/FishingRobotRecord.vue'),
    meta: { requiresAuth: true, moduleCode: 'fishing_robot' }
  },
  {
    path: '/note',
    name: 'Note',
    component: () => import('../views/Note.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/combat-mistake',
    name: 'CombatMistake',
    component: () => import('../views/CombatMistake.vue'),
    meta: { requiresAuth: true }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

const userModuleConfigCache = new Map<string, Map<string, { isReadable: number; isWritable: number }>>()

async function checkModuleAccess(to: any): Promise<boolean> {
  const meta = to.meta as RouteMeta
  if (!meta.moduleCode) return true

  const username = localStorage.getItem('username') || ''
  let configMap = userModuleConfigCache.get(username)

  if (!configMap) {
    try {
      const { default: request } = await import('../utils/request')
      const res = await request.get('/user/config/list')
      configMap = new Map()
      if (Array.isArray(res)) {
        res.forEach((item: { moduleCode: string; isReadable: number; isWritable: number }) => {
          configMap!.set(item.moduleCode, { isReadable: item.isReadable, isWritable: item.isWritable })
        })
      }
      userModuleConfigCache.set(username, configMap)
    } catch {
      console.warn('Failed to load module config, allowing access by default')
      return true
    }
  }

  const config = configMap.get(meta.moduleCode)
  if (!config) return true
  return config.isReadable === 1 || config.isWritable === 1
}

router.beforeEach(async (to, _from) => {
  const token = localStorage.getItem('token')
  if (to.meta.requiresAuth && !token) {
    return '/login'
  } else if (to.path === '/login' && token) {
    return '/'
  } else if (to.meta.requiresAuth && token) {
    try {
      const allowed = await checkModuleAccess(to)
      if (!allowed) {
        return '/'
      }
    } catch {
      return '/'
    }
  }
})

export { userModuleConfigCache }
export default router
