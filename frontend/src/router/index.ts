import { createRouter, createWebHistory } from 'vue-router'
import type { RouteRecordRaw } from 'vue-router'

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
    meta: { requiresAuth: true }
  },
  {
    path: '/history',
    name: 'History',
    component: () => import('../views/History.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/goal',
    name: 'Goal',
    component: () => import('../views/Goal.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/legendary',
    name: 'Legendary',
    component: () => import('../views/Legendary.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/pet-heart',
    name: 'PetHeart',
    component: () => import('../views/PetHeart.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/furnace-category',
    name: 'FurnaceCategory',
    component: () => import('../views/FurnaceCategory.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/furnace-record',
    name: 'FurnaceRecord',
    component: () => import('../views/FurnaceRecord.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/character',
    name: 'Character',
    component: () => import('../views/Character.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/fishing-bait-recipe',
    name: 'FishingBaitRecipe',
    component: () => import('../views/FishingRobotBaitRecipe.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/fishing-robot-position',
    name: 'FishingRobotPosition',
    component: () => import('../views/FishingRobotPosition.vue'),
    meta: { requiresAuth: true }
  },
  {
    path: '/fishing-robot-record',
    name: 'FishingRobotRecord',
    component: () => import('../views/FishingRobotRecord.vue'),
    meta: { requiresAuth: true }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, _from, next) => {
  const token = localStorage.getItem('token')
  if (to.meta.requiresAuth && !token) {
    next('/login')
  } else if (to.path === '/login' && token) {
    next('/')
  } else {
    next()
  }
})

export default router
