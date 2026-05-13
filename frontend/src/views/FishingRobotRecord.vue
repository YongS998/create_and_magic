<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useMessage, NSelect, NInputNumber, NSpin, NPopconfirm } from 'naive-ui'
import request from '../utils/request'

const message = useMessage()

interface GameCharacter { id: number; name: string }
interface BaitBallRecipe { id: number; name: string }
interface FishingRobotPosition { id: number; name: string }
interface FishingRobotRecord {
  id: number; characterId: number; characterName: string; positionId: number
  positionName: string; recipeId: number; recipeName: string; baitBallCount: number
  startTime: string; estimatedFinishTime: string; createdAt: string
}

const characters = ref<GameCharacter[]>([])
const recipes = ref<BaitBallRecipe[]>([])
const positions = ref<FishingRobotPosition[]>([])
const records = ref<FishingRobotRecord[]>([])
const loading = ref(false)
const saving = ref(false)
const filterCharacterId = ref<number | null>(null)

const characterOptions = computed(() => characters.value.map(c => ({ label: c.name, value: c.id })))
const recipeOptions = computed(() => recipes.value.map(r => ({ label: r.name, value: r.id })))
const positionOptions = computed(() => positions.value.map(p => ({ label: p.name, value: p.id })))

const form = ref({ characterId: null as number | null, positionId: null as number | null, recipeId: null as number | null, baitBallCount: 6 })

const groupedByDate = computed(() => {
  const map = new Map<string, FishingRobotRecord[]>()
  records.value.forEach(r => {
    const date = r.startTime.split(' ')[0]
    if (!map.has(date)) map.set(date, [])
    map.get(date)!.push(r)
  })
  return Array.from(map.entries()).sort((a, b) => b[0].localeCompare(a[0])).map(([date, items]) => ({ date, items }))
})

const formatDisplayDate = (dateStr: string) => {
  const parts = dateStr.split('-')
  return `${parseInt(parts[0])}年${parseInt(parts[1])}月${parseInt(parts[2])}日`
}

const fetchCharacters = async () => {
  try { characters.value = await request.get('/character/list') } catch { /* ignore */ }
}
const fetchRecipes = async () => {
  try { recipes.value = await request.get('/bait-ball-recipe/list') } catch { /* ignore */ }
}
const fetchPositions = async () => {
  try { positions.value = await request.get('/fishing-robot-position/list') } catch { /* ignore */ }
}
const fetchRecords = async () => {
  loading.value = true
  try {
    const params: Record<string, string | number> = {}
    if (filterCharacterId.value) params.characterId = filterCharacterId.value
    records.value = await request.get('/fishing-robot/list', { params })
  } catch { message.error('获取钓鱼记录失败') }
  finally { loading.value = false }
}

const fetchAll = async () => { await Promise.all([fetchCharacters(), fetchRecipes(), fetchPositions(), fetchRecords()]) }

const handleAdd = async () => {
  if (!form.value.characterId) { message.warning('请选择角色'); return }
  if (!form.value.positionId) { message.warning('请选择钓鱼位置'); return }
  if (!form.value.recipeId) { message.warning('请选择诱饵球配方'); return }
  if (form.value.baitBallCount < 1 || form.value.baitBallCount > 6) { message.warning('诱饵球数量必须在1-6之间'); return }

  saving.value = true
  try {
    await request.post('/fishing-robot/create', {
      characterId: form.value.characterId, positionId: form.value.positionId,
      recipeId: form.value.recipeId, baitBallCount: form.value.baitBallCount
    })
    message.success('钓鱼机器人已部署')
    form.value.baitBallCount = 6
    await fetchRecords()
  } catch (error: any) { message.error(error?.message || '添加失败') }
  finally { saving.value = false }
}

const handleDelete = async (id: number) => {
  try { await request.delete(`/fishing-robot/delete/${id}`); message.success('记录已删除'); await fetchRecords() }
  catch { message.error('删除失败') }
}

const handleSearch = () => { fetchRecords() }
const handleResetFilter = () => { filterCharacterId.value = null; fetchRecords() }

onMounted(() => { fetchAll() })
</script>

<template>
  <div class="magic-page">
    <div class="magic-page-header">
      <div class="magic-page-header__left">
        <div class="magic-page-header__icon">▧</div>
        <div>
          <div class="magic-page-header__title">钓鱼记录</div>
          <div class="magic-page-header__subtitle">追踪钓鱼机器人的作业</div>
        </div>
      </div>
    </div>

    <!-- Quick Add -->
    <div class="magic-quick-form" style="margin-bottom: 20px">
      <div class="magic-quick-form__title">▧ 部署机器人</div>
      <div class="fishing-form-grid">
        <div class="fishing-form-field">
          <label class="quick-label">角色</label>
          <NSelect v-model:value="form.characterId" :options="characterOptions" placeholder="选择角色" clearable />
        </div>
        <div class="fishing-form-field">
          <label class="quick-label">位置</label>
          <NSelect v-model:value="form.positionId" :options="positionOptions" placeholder="选择位置" clearable />
        </div>
        <div class="fishing-form-field">
          <label class="quick-label">配方</label>
          <NSelect v-model:value="form.recipeId" :options="recipeOptions" placeholder="选择配方" clearable />
        </div>
        <div class="fishing-form-field">
          <label class="quick-label">诱饵球数</label>
          <NInputNumber v-model:value="form.baitBallCount" :min="1" :max="6" style="width: 100%" />
        </div>
        <div class="fishing-form-field fishing-form-field--action">
          <button class="magic-btn magic-btn--primary" @click="handleAdd"
            :disabled="!form.characterId || !form.positionId || !form.recipeId || saving">
            {{ saving ? '...' : '✦ 部署' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Filter -->
    <div class="magic-filter" style="margin-bottom: 20px">
      <span class="magic-filter__label">筛选</span>
      <div class="magic-filter__group">
        <NSelect v-model:value="filterCharacterId" :options="characterOptions" placeholder="角色" style="width: 180px" clearable />
      </div>
      <button class="magic-btn magic-btn--small" @click="handleSearch">搜索</button>
      <button class="magic-btn magic-btn--small" @click="handleResetFilter">重置</button>
    </div>

    <!-- Records -->
    <NSpin :show="loading">
      <div v-if="groupedByDate.length === 0" class="magic-card" style="text-align: center; padding: 48px">
        <div class="magic-empty__icon">▧</div>
        <div class="magic-empty__text">暂无钓鱼记录</div>
      </div>
      <div v-else style="display: flex; flex-direction: column; gap: 12px">
        <div v-for="group in groupedByDate" :key="group.date" class="fishing-group magic-card magic-card--compact">
          <div class="fishing-group__head">
            <span class="fishing-group__date">{{ formatDisplayDate(group.date) }}</span>
            <span class="magic-tag magic-tag--gold">{{ group.items.length }} 次</span>
          </div>
          <div v-for="item in group.items" :key="item.id" class="fishing-item">
            <div class="fishing-item__info">
              <span class="magic-tag magic-tag--blue">{{ item.characterName }}</span>
              <span style="color: var(--text-muted)">在</span>
              <span class="magic-tag magic-tag--amber">{{ item.positionName }}</span>
              <span style="color: var(--text-muted)">放置了</span>
              <span class="magic-tag magic-tag--green">×{{ item.baitBallCount }}</span>
              <span class="magic-tag magic-tag--gold">{{ item.recipeName }}</span>
            </div>
            <div class="fishing-item__meta">
              <span class="fishing-item__time">{{ item.baitBallCount }}个诱饵球，{{ item.estimatedFinishTime }} 完成</span>
              <NPopconfirm @positive-click="handleDelete(item.id)">
                <template #trigger>
                  <button class="magic-btn magic-btn--small magic-btn--danger">删除</button>
                </template>
                确定删除？
              </NPopconfirm>
            </div>
          </div>
        </div>
      </div>
    </NSpin>
  </div>
</template>

<style scoped>
.fishing-form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
  gap: 12px;
  align-items: end;
}

.quick-label {
  display: block;
  font-family: var(--font-display);
  font-size: 0.65rem;
  color: var(--text-secondary);
  letter-spacing: 0.08em;
  text-transform: uppercase;
  margin-bottom: 4px;
}

.fishing-form-field--action {
  display: flex;
  align-items: flex-end;
}

.fishing-group__head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 8px;
  padding-bottom: 8px;
  border-bottom: 1px solid var(--border-subtle);
}

.fishing-group__date {
  font-family: var(--font-display);
  font-size: 0.9rem;
  font-weight: 600;
  color: var(--text-primary);
}

.fishing-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 0;
  border-bottom: 1px solid rgba(255, 255, 255, 0.03);
  gap: 12px;
  flex-wrap: wrap;
}

.fishing-item:last-child { border-bottom: none; }

.fishing-item__info {
  display: flex;
  align-items: center;
  gap: 6px;
  flex-wrap: wrap;
}

.fishing-item__meta {
  display: flex;
  align-items: center;
  gap: 8px;
}

.fishing-item__time {
  font-size: 0.78rem;
  color: var(--text-secondary);
}
</style>
