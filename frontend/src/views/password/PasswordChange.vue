<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container" style="max-width: 500px;">
      <h2 style="margin: 30px 0 20px; font-weight: 600; text-align: center;">
        <i class="fas fa-key" style="color: var(--theme-color-primary);"></i>
        修改密码
      </h2>
      
      <div class="card p-4">
        <form @submit.prevent="changePassword">
          <div class="mb-3">
            <label class="form-label">当前密码 <span class="text-danger">*</span></label>
            <div class="input-group">
              <input 
                :type="showOldPassword ? 'text' : 'password'" 
                class="form-control" 
                v-model="form.oldPassword"
                placeholder="请输入当前密码"
                required
              />
              <button 
                type="button" 
                class="btn btn-outline-secondary"
                @click="showOldPassword = !showOldPassword"
              >
                <i :class="showOldPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
              </button>
            </div>
          </div>
          
          <div class="mb-3">
            <label class="form-label">新密码 <span class="text-danger">*</span></label>
            <div class="input-group">
              <input 
                :type="showNewPassword ? 'text' : 'password'" 
                class="form-control" 
                v-model="form.newPassword"
                placeholder="请输入新密码"
                required
              />
              <button 
                type="button" 
                class="btn btn-outline-secondary"
                @click="showNewPassword = !showNewPassword"
              >
                <i :class="showNewPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
              </button>
            </div>
          </div>
          
          <div class="mb-4">
            <label class="form-label">确认新密码 <span class="text-danger">*</span></label>
            <div class="input-group">
              <input 
                :type="showConfirmPassword ? 'text' : 'password'" 
                class="form-control" 
                v-model="form.confirmPassword"
                placeholder="请再次输入新密码"
                required
              />
              <button 
                type="button" 
                class="btn btn-outline-secondary"
                @click="showConfirmPassword = !showConfirmPassword"
              >
                <i :class="showConfirmPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
              </button>
            </div>
          </div>
          
          <div v-if="error" class="alert alert-danger" style="font-size: 14px;">
            <i class="fas fa-exclamation-circle"></i> {{ error }}
          </div>
          
          <div v-if="success" class="alert alert-success" style="font-size: 14px;">
            <i class="fas fa-check-circle"></i> 密码修改成功！
          </div>
          
          <button 
            type="submit" 
            class="btn btn-primary w-100 py-3"
            style="font-size: 16px; font-weight: 600;"
            :disabled="loading"
          >
            <i v-if="loading" class="fas fa-spinner fa-spin"></i>
            <span v-else>确认修改</span>
          </button>
        </form>
      </div>
    </div>
    
    <MallFooter />
  </div>
</template>

<script setup>
import { ref } from 'vue'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'

const form = ref({
  oldPassword: '',
  newPassword: '',
  confirmPassword: ''
})

const showOldPassword = ref(false)
const showNewPassword = ref(false)
const showConfirmPassword = ref(false)
const loading = ref(false)
const error = ref('')
const success = ref(false)

const changePassword = async () => {
  error.value = ''
  success.value = false
  
  if (form.value.newPassword !== form.value.confirmPassword) {
    error.value = '两次输入的新密码不一致'
    return
  }
  
  if (form.value.newPassword.length < 6) {
    error.value = '新密码长度不能少于6位'
    return
  }
  
  loading.value = true
  
  try {
    await new Promise(resolve => setTimeout(resolve, 1000))
    success.value = true
    form.value = {
      oldPassword: '',
      newPassword: '',
      confirmPassword: ''
    }
  } catch (err) {
    error.value = err.message || '修改失败，请稍后重试'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
</style>
