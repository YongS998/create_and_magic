<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useMessage, NCard, NText, NDivider, NTag, NSwitch } from 'naive-ui'
import request from '../utils/request'
import { userModuleConfigCache } from '../router/index'

const emit = defineEmits<{
  (e: 'saved'): void
  (e: 'cancel'): void
}>()

const message = useMessage()
const saving = ref(false)

interface ModuleConfig {
  moduleCode: string
  isReadable: number
  isWritable: number
}

interface ModuleDisplay {
  code: string
  name: string
  description: string
  pages: string[]
}

const moduleDisplayList: ModuleDisplay[] = [
  { code: 'coin_record', name: '金币记账', description: '记录每日金币收支', pages: ['记账', '历史记录'] },
  { code: 'game_goal', name: '游戏目标', description: '追踪开礼盒/攒物资目标', pages: ['游戏目标'] },
  { code: 'legendary_quest', name: '传说任务', description: '记录每日传说任务完成情况', pages: ['传说任务'] },
  { code: 'pet_heart', name: '宠物之心', description: '记录宠物之心获取情况', pages: ['宠物之心'] },
  { code: 'furnace', name: '熔炉工坊', description: '管理熔炉分类和熔炼记录', pages: ['熔炉分类', '熔炉时间'] },
  { code: 'fishing_robot', name: '钓鱼机器人', description: '诱饵球配方和钓鱼记录', pages: ['诱饵球配方', '机器人位置', '钓鱼记录'] },
  { code: 'character', name: '角色管理', description: '管理游戏角色', pages: ['角色管理'] }
]

const configs = ref<Map<string, ModuleConfig>>(new Map())

async function loadConfigs() {
  try {
    const res = await request.get('/user/config/list')
    const map = new Map<string, ModuleConfig>()
    if (Array.isArray(res)) {
      res.forEach((item: ModuleConfig) => {
        map.set(item.moduleCode, item)
      })
    }
    configs.value = map
  } catch (e) {
    console.error('加载配置失败:', e)
    message.error('加载配置失败')
  }
}

function getConfig(code: string): ModuleConfig {
  return configs.value.get(code) || { moduleCode: code, isReadable: 1, isWritable: 1 }
}

function toggleReadable(code: string, value: boolean) {
  const config = getConfig(code)
  config.isReadable = value ? 1 : 0
  configs.value.set(code, config)
}

function toggleWritable(code: string, value: boolean) {
  const config = getConfig(code)
  config.isWritable = value ? 1 : 0
  configs.value.set(code, config)
}

async function saveConfigs() {
  saving.value = true
  try {
    const list = Array.from(configs.value.values())
    await request.post('/user/config/update', list)
    message.success('保存成功')
    const username = localStorage.getItem('username') || ''
    userModuleConfigCache.delete(username)
    emit('saved')
  } catch (e) {
    console.error('保存失败:', e)
    message.error('保存失败')
  } finally {
    saving.value = false
  }
}

onMounted(() => {
  loadConfigs()
})
</script>

<template>
  <div style="max-height: 60vh; overflow-y: auto;">
    <div style="padding: 16px 0;">
      <NText type="info" style="font-size: 13px;">
        关闭模块后，前端菜单将隐藏，后端接口也会拒绝相应的添加/修改/删除请求。
      </NText>
      <NDivider style="margin: 16px 0;" />
      
      <div v-for="mod in moduleDisplayList" :key="mod.code" style="margin-bottom: 12px;">
        <NCard :bordered="true" size="small">
          <div style="display: flex; justify-content: space-between; align-items: center; gap: 16px;">
            <div style="flex: 1;">
              <NText strong style="font-size: 15px;">{{ mod.name }}</NText>
              <div style="margin-top: 4px;">
                <NText depth="3" style="font-size: 12px;">{{ mod.description }}</NText>
              </div>
              <div style="margin-top: 6px; display: flex; gap: 4px; flex-wrap: wrap;">
                <NTag v-for="page in mod.pages" :key="page" size="small" round>{{ page }}</NTag>
              </div>
            </div>
            <div style="display: flex; gap: 16px; align-items: center;">
              <div style="display: flex; flex-direction: column; gap: 4px; align-items: center;">
                <NSwitch
                  :value="getConfig(mod.code).isReadable === 1"
                  @update:value="(v: boolean) => toggleReadable(mod.code, v)"
                />
                <NText depth="3" style="font-size: 11px;">查看</NText>
              </div>
              <div style="display: flex; flex-direction: column; gap: 4px; align-items: center;">
                <NSwitch
                  :value="getConfig(mod.code).isWritable === 1"
                  @update:value="(v: boolean) => toggleWritable(mod.code, v)"
                />
                <NText depth="3" style="font-size: 11px;">写入</NText>
              </div>
            </div>
          </div>
        </NCard>
      </div>
    </div>
    
    <div style="display: flex; justify-content: flex-end; gap: 8px; padding: 12px 0; border-top: 1px solid var(--border-subtle); margin-top: 8px;">
      <button 
        class="btn-cancel"
        style="padding: 6px 16px; border-radius: 6px; background: transparent; border: 1px solid var(--border-subtle); color: var(--text-secondary); cursor: pointer;"
        @click="$emit('cancel')"
      >取消</button>
      <button 
        class="btn-save"
        style="padding: 6px 16px; border-radius: 6px; background: var(--gold); border: none; color: #000; cursor: pointer; font-weight: 600;"
        :disabled="saving"
        @click="saveConfigs"
      >{{ saving ? '保存中...' : '保存设置' }}</button>
    </div>
  </div>
</template>
