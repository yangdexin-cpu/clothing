<template>
  <header class="admin-header">
    <div class="header-content">
      <div class="logo-area" @click="goHome">
        <i class="fas fa-tachometer-alt"></i>
        <span>后台管理系统</span>
      </div>
      
      <div class="menu-area">
        <router-link to="/admin" class="menu-item" :class="{ active: isActive('') }">
          <i class="fas fa-home"></i> 首页
        </router-link>
        <router-link to="/admin/users" class="menu-item" :class="{ active: isActive('users') }">
          <i class="fas fa-users"></i> 用户管理
        </router-link>
        <router-link to="/admin/goods" class="menu-item" :class="{ active: isActive('goods') }">
          <i class="fas fa-box"></i> 商品管理
        </router-link>
        <router-link to="/admin/shops" class="menu-item" :class="{ active: isActive('shops') }">
          <i class="fas fa-store"></i> 店铺管理
        </router-link>
      </div>
      
      <div class="user-area">
        <img class="avatar-img" :src="userStore.user?.avatar || '/default-avatar.png'" />
        <div class="dropdown">
          <button 
            class="dropdown-toggle" 
            type="button" 
            data-bs-toggle="dropdown" 
            aria-expanded="false"
          >
            {{ userStore.user?.nickname }}
            <span class="badge" style="background: linear-gradient(135deg, #ffcc00, #ff9900);">
              管理员
            </span>
          </button>
          <ul class="dropdown-menu dropdown-menu-end">
            <li><hr class="dropdown-divider"></li>
            <li>
              <router-link class="dropdown-item" to="/password-change">
                <i class="fas fa-key"></i> 修改密码
              </router-link>
            </li>
            <li>
              <router-link class="dropdown-item" to="/">
                <i class="fas fa-shopping-bag"></i> 返回商城页面
              </router-link>
            </li>
            <li>
              <a class="dropdown-item" href="#" @click.prevent="handleLogout">
                <i class="fas fa-sign-out-alt"></i> 退出登录
              </a>
            </li>
          </ul>
        </div>
      </div>
    </div>
    
    <div class="modal fade" id="adminLogoutModal" tabindex="-1">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">退出登录</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body">
            您确认要退出当前已经登录的用户吗？
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
            <button type="button" class="btn btn-danger" @click="confirmLogout">退出登录</button>
          </div>
        </div>
      </div>
    </div>
  </header>
</template>

<script setup>
import { useRoute, useRouter } from 'vue-router'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const isActive = (path) => {
  if (path === '') {
    return route.path === '/admin'
  }
  return route.path.includes(path)
}

const goHome = () => {
  router.push('/admin')
}

const handleLogout = () => {
  const modal = new (window.bootstrap).Modal(document.getElementById('adminLogoutModal'))
  modal.show()
}

const confirmLogout = () => {
  userStore.logout()
}
</script>

<style scoped>
.logo-area {
  cursor: pointer;
}
</style>
