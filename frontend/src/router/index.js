import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/stores/user'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: () => import('@/views/mall/Index.vue'),
    meta: { title: '服装大卖场 - 首页' }
  },
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/edge/Login.vue'),
    meta: { title: '登录', guest: true }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('@/views/edge/Register.vue'),
    meta: { title: '注册', guest: true }
  },
  {
    path: '/goods',
    name: 'GoodsList',
    component: () => import('@/views/mall/GoodsList.vue'),
    meta: { title: '商品列表' }
  },
  {
    path: '/goods/:id',
    name: 'GoodsDetail',
    component: () => import('@/views/mall/GoodsDetail.vue'),
    meta: { title: '商品详情' }
  },
  {
    path: '/shops',
    name: 'ShopList',
    component: () => import('@/views/mall/ShopList.vue'),
    meta: { title: '店铺列表' }
  },
  {
    path: '/shop/:id',
    name: 'ShopDetail',
    component: () => import('@/views/mall/ShopDetail.vue'),
    meta: { title: '店铺详情' }
  },
  {
    path: '/search',
    name: 'Search',
    component: () => import('@/views/mall/Search.vue'),
    meta: { title: '搜索结果' }
  },
  {
    path: '/cart',
    name: 'Cart',
    component: () => import('@/views/mall/Cart.vue'),
    meta: { title: '购物车', requiresAuth: true }
  },
  {
    path: '/orders',
    name: 'Orders',
    component: () => import('@/views/order/OrderList.vue'),
    meta: { title: '我的订单', requiresAuth: true }
  },
  {
    path: '/orders/:id',
    name: 'OrderDetail',
    component: () => import('@/views/order/OrderDetail.vue'),
    meta: { title: '订单详情', requiresAuth: true }
  },
  {
    path: '/order-confirm',
    name: 'OrderConfirm',
    component: () => import('@/views/order/OrderConfirm.vue'),
    meta: { title: '确认订单', requiresAuth: true }
  },
  {
    path: '/address',
    name: 'AddressList',
    component: () => import('@/views/address/AddressList.vue'),
    meta: { title: '收货地址', requiresAuth: true }
  },
  {
    path: '/password-change',
    name: 'PasswordChange',
    component: () => import('@/views/password/PasswordChange.vue'),
    meta: { title: '修改密码', requiresAuth: true }
  },
  {
    path: '/admin',
    name: 'Admin',
    component: () => import('@/views/admin/Admin.vue'),
    meta: { title: '后台管理', requiresAuth: true, requiresAdmin: true },
    children: [
      {
        path: '',
        name: 'AdminHome',
        component: () => import('@/views/admin/Dashboard.vue')
      },
      {
        path: 'users',
        name: 'AdminUsers',
        component: () => import('@/views/admin/UserManagement.vue')
      },
      {
        path: 'goods',
        name: 'AdminGoods',
        component: () => import('@/views/admin/GoodsManagement.vue')
      },
      {
        path: 'shops',
        name: 'AdminShops',
        component: () => import('@/views/admin/ShopManagement.vue')
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior(to, from, savedPosition) {
    return savedPosition || { top: 0 }
  }
})

router.beforeEach((to, from, next) => {
  document.title = to.meta.title || '服装大卖场'
  
  const userStore = useUserStore()
  const isAuthenticated = userStore.isLoggedIn
  const isAdmin = userStore.user?.isSuperAdmin
  
  if (to.meta.requiresAuth && !isAuthenticated) {
    next('/login')
  } else if (to.meta.requiresAdmin && !isAdmin) {
    next('/')
  } else if (to.meta.guest && isAuthenticated) {
    next('/')
  } else {
    next()
  }
})

export default router
