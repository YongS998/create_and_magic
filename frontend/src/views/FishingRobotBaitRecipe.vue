<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { NDataTable } from 'naive-ui'
import type { DataTableColumns } from 'naive-ui'
import request from '../utils/request'

interface BaitBallRecipe {
  id: number; name: string; runeCrystalCost: number; brokenPearlCost: number
  crustaceanCost: number; crustaceanType: string | null; durationHours: number; sortOrder: number; createdAt: string
}

const columns: DataTableColumns<BaitBallRecipe> = [
  { title: '排序', key: 'sortOrder', width: 80 },
  { title: '配方名称', key: 'name' },
  { title: '符文魔晶', key: 'runeCrystalCost', width: 100, render: (row) => `×${row.runeCrystalCost}` },
  { title: '碎珍珠', key: 'brokenPearlCost', width: 100, render: (row) => `×${row.brokenPearlCost}` },
  {
    title: '甲壳类', key: 'crustaceanInfo', width: 150,
    render: (row) => row.crustaceanCost === 0 ? '-' : `${row.crustaceanType || '混合'} ×${row.crustaceanCost}`
  },
  { title: '耗时', key: 'durationHours', width: 100, render: (row) => `${row.durationHours}小时` }
]

const records = ref<BaitBallRecipe[]>([])
const loading = ref(false)

const fetchList = async () => {
  loading.value = true
  try { records.value = await request.get('/bait-ball-recipe/list') }
  catch { console.error('获取配方列表失败') }
  finally { loading.value = false }
}

onMounted(() => { fetchList() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">▥</div>
        <div>
          <div class="magic-page-header__title">诱饵球配方</div>
          <div class="magic-page-header__subtitle">钓鱼用诱饵球配方一览</div>
        </div>
      </div>
    </div>

    <div class="magic-card">
      <NDataTable :columns="columns" :data="records" :loading="loading" :bordered="false" size="small" :pagination="false" />
    </div>
  </div>
</template>
