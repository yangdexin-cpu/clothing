<template>
  <header class="mall-header">
    <div class="header-content">
      <img src="/logo.png" alt="Logo" class="logo-img" @click="goHome" />
      
      <div class="menu-area">
        <router-link to="/" class="menu-item">首页</router-link>
        <router-link to="/cart" class="menu-item">
          购物车
          <span v-if="cartStore.totalCount > 0" class="badge badge-danger">
            {{ cartStore.totalCount }}
          </span>
        </router-link>
        <router-link to="/orders" class="menu-item">订单</router-link>
        <router-link to="/shops" class="menu-item">店铺</router-link>
        <router-link to="/goods" class="menu-item">商品</router-link>
      </div>
      
      <form class="input-group goods-search-bar" @submit.prevent="handleSearch">
        <input 
          type="text" 
          class="form-control" 
          placeholder="搜索商品..." 
          v-model="keyword"
        />
        <button class="btn btn-primary" type="submit">
          <i class="fas fa-search"></i>
        </button>
      </form>
      
      <div class="user-area">
        <template v-if="userStore.isLoggedIn">
          <img class="avatar-img" :src="userStore.user?.avatar || '/default-avatar.png'" />
          <div class="dropdown">
            <button 
              class="dropdown-toggle" 
              type="button" 
              data-bs-toggle="dropdown" 
              aria-expanded="false"
            >
              {{ userStore.user?.nickname }}
              <span 
                v-if="userStore.user?.isSuperAdmin" 
                class="badge"
                style="background: linear-gradient(135deg, #ffcc00, #ff9900); margin-left: 8px;"
              >
                管理员
              </span>
              <span 
                v-else 
                class="badge"
                style="background: linear-gradient(135deg, var(--theme-color-primary), var(--theme-color-secondary)); margin-left: 8px;"
              >
                普通用户
              </span>
            </button>
            <ul class="dropdown-menu">
              <li>
                <router-link class="dropdown-item" to="/address">
                  <i class="fas fa-map-marker-alt"></i> 收货地址管理
                </router-link>
              </li>
              <li v-if="userStore.user?.isSuperAdmin">
                <router-link class="dropdown-item" to="/admin">
                  <i class="fas fa-tachometer-alt"></i> 返回后台管理
                </router-link>
              </li>
              <li>
                <router-link class="dropdown-item" to="/password-change">
                  <i class="fas fa-key"></i> 修改密码
                </router-link>
              </li>
              <li><hr class="dropdown-divider"></li>
              <li>
                <a class="dropdown-item" href="#" @click.prevent="handleLogout">
                  <i class="fas fa-sign-out-alt"></i> 退出登录
                </a>
              </li>
            </ul>
          </div>
        </template>
        
        <template v-else>
          <router-link to="/register" class="btn btn-outline-primary btn-sm">立即注册</router-link>
          <router-link to="/login" class="btn btn-outline-success btn-sm">登录</router-link>
        </template>
      </div>
    </div>
    
    <div class="modal fade" id="logoutModal" tabindex="-1">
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
import { ref, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { useCartStore } from '@/stores/cart'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()
const cartStore = useCartStore()

const keyword = ref('')

onMounted(() => {
  if (route.query.keyword) {
    keyword.value = route.query.keyword
  }
})

const goHome = () => {
  router.push('/')
}

const handleSearch = () => {
  if (keyword.value.trim()) {
    router.push({ path: '/search', query: { keyword: keyword.value } })
  }
}

const handleLogout = () => {
  const modal = new (window.bootstrap).Modal(document.getElementById('logoutModal'))
  modal.show()
}

const confirmLogout = () => {
  userStore.logout()
}
</script>

<style scoped>
.logo-img {
  cursor: pointer;
}

.badge {
  position: absolute;
  top: -8px;
  right: -8px;
  font-size: 10px;
  padding: 2px 6px;
}

.menu-item {
  position: relative;
}
</style>
