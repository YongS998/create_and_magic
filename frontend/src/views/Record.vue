<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { NCard, NForm, NFormItem, NInputNumber, NButton } from 'naive-ui'
import { useMessage } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()
const router = useRouter()
const formRef = ref()
const loading = ref(false)
const formData = ref({
  balance: null as number | null
})

const rules = {
  balance: {
    required: true,
    type: 'number',
    message: '请输入金币数量',
    trigger: ['blur', 'change']
  }
}

const handleSubmit = async () => {
  try {
    await formRef.value?.validate()
    loading.value = true
    
    await request.post('/record/add', {
      balance: formData.value.balance
    })
    
    message.success('记账成功')
    formData.value.balance = null
    router.push('/')
  } catch (error: any) {
    if (error?.errors) {
      return
    }
    console.error('记账失败:', error)
    message.error('记账失败')
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div style="max-width: 600px; margin: 0 auto">
    <NCard title="记账" :bordered="false">
      <NForm ref="formRef" :model="formData" :rules="rules" label-placement="left" label-width="100">
        <NFormItem label="今日总金币" path="balance">
          <NInputNumber
            v-model:value="formData.balance"
            :min="0"
            placeholder="请输入今日总金币"
            style="width: 100%"
          />
        </NFormItem>
        <NFormItem>
          <NButton type="primary" @click="handleSubmit" :loading="loading" block>
            提交
          </NButton>
        </NFormItem>
      </NForm>
    </NCard>
  </div>
</template>

<style scoped>
</style>
