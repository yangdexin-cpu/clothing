<template>
  <div>
    <h2 style="font-weight: 600; margin-bottom: 24px;">
      <i class="fas fa-tachometer-alt" style="color: var(--theme-color-primary);"></i>
      控制台
    </h2>
    
    <div class="row g-4 mb-4">
      <div class="col-md-3">
        <div class="card text-center p-4">
          <i class="fas fa-users" style="font-size: 48px; color: #3498db;"></i>
          <h3 class="mt-3" style="font-weight: 700;">{{ stats.users }}</h3>
          <p class="text-secondary mb-0">用户总数</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="card text-center p-4">
          <i class="fas fa-box" style="font-size: 48px; color: #e74c3c;"></i>
          <h3 class="mt-3" style="font-weight: 700;">{{ stats.goods }}</h3>
          <p class="text-secondary mb-0">商品总数</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="card text-center p-4">
          <i class="fas fa-store" style="font-size: 48px; color: #2ecc71;"></i>
          <h3 class="mt-3" style="font-weight: 700;">{{ stats.shops }}</h3>
          <p class="text-secondary mb-0">店铺总数</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="card text-center p-4">
          <i class="fas fa-file-alt" style="font-size: 48px; color: #f39c12;"></i>
          <h3 class="mt-3" style="font-weight: 700;">{{ stats.orders }}</h3>
          <p class="text-secondary mb-0">订单总数</p>
        </div>
      </div>
    </div>
    
    <div class="card">
      <div class="card-header" style="background: var(--white-color); font-weight: 600;">
        <i class="fas fa-info-circle text-primary"></i> 系统信息
      </div>
      <div class="card-body">
        <div class="row">
          <div class="col-md-6">
            <table class="table table-borderless">
              <tbody>
                <tr>
                  <td class="text-secondary">系统名称</td>
                  <td>服装大卖场管理系统</td>
                </tr>
                <tr>
                  <td class="text-secondary">技术栈</td>
                  <td>Spring Boot + Vue3</td>
                </tr>
                <tr>
                  <td class="text-secondary">前端框架</td>
                  <td>Vue3 + Vite + Bootstrap5</td>
                </tr>
              </tbody>
            </table>
          </div>
          <div class="col-md-6">
            <table class="table table-borderless">
              <tbody>
                <tr>
                  <td class="text-secondary">后端框架</td>
                  <td>Spring Boot 3.2 + Spring Security + JPA</td>
                </tr>
                <tr>
                  <td class="text-secondary">数据库</td>
                  <td>MySQL</td>
                </tr>
                <tr>
                  <td class="text-secondary">认证方式</td>
                  <td>JWT Token</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const stats = ref({
  users: 0,
  goods: 0,
  shops: 0,
  orders: 0
})

onMounted(() => {
  stats.value = {
    users: 156,
    goods: 48,
    shops: 12,
    orders: 328
  }
})
</script>

<style scoped>
</style>
