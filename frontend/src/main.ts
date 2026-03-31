import { createApp } from 'vue'
import App from './App.vue'
import router from './router'
import { create } from 'naive-ui'

const naive = create({
  components: [
    'NButton',
    'NCard',
    'NInput',
    'NInputNumber',
    'NForm',
    'NFormItem',
    'NDataTable',
    'NLayout',
    'NLayoutHeader',
    'NLayoutContent',
    'NMenu',
    'NStatistic',
    'NSpace',
    'NTag',
    'NConfigProvider',
    'NMessageProvider',
    'NMessage',
    'NDialogProvider',
    'NDialog',
    'NTabs',
    'NTabPane',
    'NAlert',
    'NSteps',
    'NStep'
  ]
})

const app = createApp(App)

app.use(naive)
app.use(router)

app.mount('#app')
