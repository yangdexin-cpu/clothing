import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { login, register } from '@/api/auth'
import router from '@/router'

export const useUserStore = defineStore('user', () => {
  const token = ref(localStorage.getItem('token') || '')
  const user = ref(JSON.parse(localStorage.getItem('user') || 'null'))
  
  const isLoggedIn = computed(() => !!token.value)
  const isAdmin = computed(() => user.value?.isSuperAdmin)
  
  const handleLogin = async (loginData) => {
    const res = await login(loginData)
    token.value = res.data.token
    user.value = {
      username: res.data.username,
      nickname: res.data.nickname,
      avatar: res.data.avatar,
      isSuperAdmin: res.data.isSuperAdmin
    }
    
    localStorage.setItem('token', token.value)
    localStorage.setItem('user', JSON.stringify(user.value))
    
    if (user.value.isSuperAdmin) {
      router.push('/admin')
    } else {
      router.push('/')
    }
  }
  
  const handleRegister = async (registerData) => {
    await register(registerData)
    router.push('/login')
  }
  
  const logout = () => {
    token.value = ''
    user.value = null
    localStorage.removeItem('token')
    localStorage.removeItem('user')
    router.push('/login')
  }
  
  return {
    token,
    user,
    isLoggedIn,
    isAdmin,
    handleLogin,
    handleRegister,
    logout
  }
})
