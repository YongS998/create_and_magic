<script setup lang="ts">
import { useRouter } from 'vue-router'

const router = useRouter()
const username = localStorage.getItem('username') || '冒险者'

const entries = [
  { title: '传说任务', subtitle: '记录每日传说任务，查看角色与月度统计', icon: '◇', path: '/legendary' },
  { title: '熔炉工坊', subtitle: '管理熔炉分类与熔炼时间记录', icon: '▣', path: '/furnace-record' },
  { title: '角色管理', subtitle: '维护角色列表与派遣期', icon: '♢', path: '/character' },
  { title: '便签本', subtitle: '随手记下需要记住的事', icon: '✎', path: '/note' }
]
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">◈</div>
        <div>
          <div class="magic-page-header__title">工作台</div>
          <div class="magic-page-header__subtitle">欢迎回来，{{ username }}</div>
        </div>
      </div>
    </div>

    <div class="workbench-grid">
      <button
        v-for="entry in entries"
        :key="entry.path"
        class="magic-card workbench-card"
        @click="router.push(entry.path)"
      >
        <span class="workbench-card__icon">{{ entry.icon }}</span>
        <span class="workbench-card__title">{{ entry.title }}</span>
        <span class="workbench-card__desc">{{ entry.subtitle }}</span>
      </button>
    </div>
  </div>
</template>

<style scoped>
.workbench-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
  gap: 16px;
}

.workbench-card {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: 8px;
  width: 100%;
  text-align: left;
  color: var(--text-primary);
  font-family: inherit;
  cursor: pointer;
  transition: transform 0.2s ease, border-color 0.2s ease;
}

.workbench-card:hover {
  transform: translateY(-2px);
}

.workbench-card__icon {
  font-size: 1.6rem;
  color: var(--gold);
}

.workbench-card__title {
  font-family: var(--font-display);
  font-size: 1.05rem;
  color: var(--text-gold);
  letter-spacing: 0.05em;
}

.workbench-card__desc {
  font-size: 0.82rem;
  color: var(--text-secondary);
  line-height: 1.6;
}
</style>
