<template>
  <div class="login-page" style="min-height: 100vh; display: flex; align-items: center; justify-content: center; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
    <div class="card" style="width: 420px; padding: 40px; border-radius: 16px;">
      <div class="text-center mb-4">
        <h2 style="font-weight: 700; color: var(--text-color-primary);">
          <i class="fas fa-user-circle" style="color: var(--theme-color-primary); margin-right: 10px;"></i>
          用户登录
        </h2>
        <p class="text-secondary mt-2">欢迎回来，登录您的账户</p>
      </div>
      
      <form @submit.prevent="handleLogin">
        <div class="mb-3">
          <label class="form-label">账号</label>
          <div class="input-group">
            <span class="input-group-text"><i class="fas fa-user"></i></span>
            <input 
              type="text" 
              class="form-control" 
              v-model="form.number" 
              placeholder="请输入账号"
              required
            />
          </div>
        </div>
        
        <div class="mb-3">
          <label class="form-label">密码</label>
          <div class="input-group">
            <span class="input-group-text"><i class="fas fa-lock"></i></span>
            <input 
              :type="showPassword ? 'text' : 'password'" 
              class="form-control" 
              v-model="form.password" 
              placeholder="请输入密码"
              required
            />
            <button 
              type="button" 
              class="btn btn-outline-secondary"
              @click="showPassword = !showPassword"
            >
              <i :class="showPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
            </button>
          </div>
        </div>
        
        <div v-if="error" class="alert alert-danger" style="font-size: 14px;">
          <i class="fas fa-exclamation-circle"></i> {{ error }}
        </div>
        
        <div class="mb-3">
          <div class="d-flex justify-content-between align-items-center">
            <div class="form-check">
              <input type="checkbox" class="form-check-input" id="remember" v-model="rememberMe" />
              <label class="form-check-label" for="remember">记住我</label>
            </div>
            <a href="#" style="color: var(--theme-color-primary);">忘记密码？</a>
          </div>
        </div>
        
        <button 
          type="submit" 
          class="btn btn-primary w-100 py-3" 
          style="font-size: 16px; font-weight: 600;"
          :disabled="loading"
        >
          <i v-if="loading" class="fas fa-spinner fa-spin"></i>
          <span v-else>登 录</span>
        </button>
      </form>
      
      <div class="text-center mt-4">
        <p class="text-secondary">
          还没有账户？
          <router-link to="/register" style="color: var(--theme-color-primary); font-weight: 600;">
            立即注册
          </router-link>
        </p>
      </div>
      
      <div class="mt-4 p-3 rounded" style="background: var(--theme-color-light);">
        <p class="text-secondary mb-1" style="font-size: 13px;">
          <i class="fas fa-info-circle"></i> 测试账号：
        </p>
        <p class="mb-0" style="font-size: 13px;">
          <strong>管理员：</strong> yangdexin / 123456<br />
          <strong>普通用户：</strong> 021 / 123456
        </p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()

const form = ref({
  number: '',
  password: ''
})

const showPassword = ref(false)
const rememberMe = ref(false)
const loading = ref(false)
const error = ref('')

const handleLogin = async () => {
  loading.value = true
  error.value = ''
  
  try {
    await userStore.handleLogin(form.value)
  } catch (err) {
    error.value = err.message || '登录失败，请检查账号和密码'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
</style>
