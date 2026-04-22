<template>
  <div class="register-page" style="min-height: 100vh; display: flex; align-items: center; justify-content: center; background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
    <div class="card" style="width: 450px; padding: 40px; border-radius: 16px;">
      <div class="text-center mb-4">
        <h2 style="font-weight: 700; color: var(--text-color-primary);">
          <i class="fas fa-user-plus" style="color: var(--theme-color-primary); margin-right: 10px;"></i>
          用户注册
        </h2>
        <p class="text-secondary mt-2">创建新账户，开始购物之旅</p>
      </div>
      
      <form @submit.prevent="handleRegister">
        <div class="mb-3">
          <label class="form-label">账号 <span class="text-danger">*</span></label>
          <input 
            type="text" 
            class="form-control" 
            v-model="form.number" 
            placeholder="请输入账号"
            required
          />
        </div>
        
        <div class="mb-3">
          <label class="form-label">昵称</label>
          <input 
            type="text" 
            class="form-control" 
            v-model="form.nickname" 
            placeholder="请输入昵称"
          />
        </div>
        
        <div class="mb-3">
          <label class="form-label">邮箱</label>
          <input 
            type="email" 
            class="form-control" 
            v-model="form.email" 
            placeholder="请输入邮箱"
          />
        </div>
        
        <div class="mb-3">
          <label class="form-label">手机号</label>
          <input 
            type="tel" 
            class="form-control" 
            v-model="form.phone" 
            placeholder="请输入手机号"
          />
        </div>
        
        <div class="mb-3">
          <label class="form-label">密码 <span class="text-danger">*</span></label>
          <div class="input-group">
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
        
        <div class="mb-3">
          <label class="form-label">确认密码 <span class="text-danger">*</span></label>
          <input 
            :type="showConfirmPassword ? 'text' : 'password'" 
            class="form-control" 
            v-model="form.passwordConfirm" 
            placeholder="请再次输入密码"
            required
          />
        </div>
        
        <div v-if="error" class="alert alert-danger" style="font-size: 14px;">
          <i class="fas fa-exclamation-circle"></i> {{ error }}
        </div>
        
        <div v-if="success" class="alert alert-success" style="font-size: 14px;">
          <i class="fas fa-check-circle"></i> 注册成功！正在跳转到登录页面...
        </div>
        
        <button 
          type="submit" 
          class="btn btn-primary w-100 py-3" 
          style="font-size: 16px; font-weight: 600;"
          :disabled="loading || success"
        >
          <i v-if="loading" class="fas fa-spinner fa-spin"></i>
          <span v-else>注 册</span>
        </button>
      </form>
      
      <div class="text-center mt-4">
        <p class="text-secondary">
          已有账户？
          <router-link to="/login" style="color: var(--theme-color-primary); font-weight: 600;">
            立即登录
          </router-link>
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
  nickname: '',
  email: '',
  phone: '',
  password: '',
  passwordConfirm: ''
})

const showPassword = ref(false)
const showConfirmPassword = ref(false)
const loading = ref(false)
const error = ref('')
const success = ref(false)

const handleRegister = async () => {
  loading.value = true
  error.value = ''
  
  if (form.value.password !== form.value.passwordConfirm) {
    error.value = '两次输入的密码不一致'
    loading.value = false
    return
  }
  
  try {
    await userStore.handleRegister(form.value)
    success.value = true
    setTimeout(() => {
      userStore.router.push('/login')
    }, 1500)
  } catch (err) {
    error.value = err.message || '注册失败，请稍后重试'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
</style>
