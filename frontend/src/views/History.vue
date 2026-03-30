<script setup lang="ts">
import { ref, onMounted, h } from 'vue'
import { NCard, NDataTable, NTag } from 'naive-ui'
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

const columns = [
  {
    title: '日期',
    key: 'date',
    width: 150
  },
  {
    title: '金币变化',
    key: 'balanceChange',
    width: 150,
    render: (row: Record) => {
      if (row.balanceChange > 0) {
        return h(NTag, { type: 'success' }, { default: () => `+${row.balanceChange}` })
      } else if (row.balanceChange < 0) {
        return h(NTag, { type: 'error' }, { default: () => `${row.balanceChange}` })
      } else {
        return h(NTag, { type: 'default' }, { default: () => '0' })
      }
    }
  },
  {
    title: '记录时间',
    key: 'createdAt',
    width: 200
  }
]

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

onMounted(() => {
  fetchRecords()
})
</script>

<template>
  <div style="max-width: 1000px; margin: 0 auto">
    <NCard title="历史记录" :bordered="false">
      <NDataTable
        :columns="columns"
        :data="records"
        :loading="loading"
        :pagination="{ pageSize: 10 }"
      />
    </NCard>
  </div>
</template>

<style scoped>
</style>
