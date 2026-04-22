import { createApp } from 'vue'
import { createPinia } from 'pinia'
import router from './router'
import App from './App.vue'

import 'bootstrap/dist/css/bootstrap.min.css'
import 'bootstrap/dist/js/bootstrap.bundle.min.js'
import './styles/common/variable.css'
import './styles/common/base.css'
import './styles/common/mall-common.css'

const app = createApp(App)

app.use(createPinia())
app.use(router)

app.mount('#app')
