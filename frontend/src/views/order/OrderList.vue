<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <h2 style="margin: 30px 0 20px; font-weight: 600;">
        <i class="fas fa-file-alt" style="color: var(--theme-color-primary);"></i>
        我的订单
      </h2>
      
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
          <span class="visually-hidden">Loading...</span>
        </div>
      </div>
      
      <div v-else-if="orders.length === 0" class="text-center py-5">
        <i class="fas fa-file-alt" style="font-size: 64px; color: var(--text-color-light);"></i>
        <h3 class="mt-3 text-secondary">暂无订单</h3>
        <router-link to="/" class="btn btn-primary mt-3">
          <i class="fas fa-shopping-bag"></i> 去逛逛
        </router-link>
      </div>
      
      <div v-else>
        <div v-for="order in orders" :key="order.id" class="card mb-4">
          <div class="card-header d-flex justify-content-between align-items-center" style="background: var(--white-color);">
            <div>
              <span class="text-secondary">订单号：</span>
              <span style="font-weight: 600;">{{ order.orderNo }}</span>
              <span class="text-secondary ms-3">{{ order.createAt }}</span>
            </div>
            <div>
              <span :class="['badge', getOrderStateClass(order.orderState)]">
                {{ getOrderStateText(order.orderState) }}
              </span>
            </div>
          </div>
          
          <div class="card-body">
            <div 
              v-for="(item, index) in order.orderItems" 
              :key="item.id"
              class="d-flex align-items-center py-3"
              :style="index < order.orderItems.length - 1 ? 'border-bottom: 1px solid var(--border-color);' : ''"
            >
              <img 
                :src="getItemImage(item)" 
                class="rounded"
                style="width: 80px; height: 80px; object-fit: cover; margin-right: 16px;"
              />
              <div class="flex-grow-1">
                <h5 style="font-size: 14px; font-weight: 600; margin-bottom: 4px;">
                  {{ item.goodsName }}
                </h5>
                <p class="text-secondary mb-0" style="font-size: 12px;">
                  {{ item.skuRemark || '默认规格' }}
                </p>
              </div>
              <div style="text-align: right;">
                <p style="font-weight: 600; margin-bottom: 4px;">
                  ¥{{ item.currentPrice }}
                </p>
                <p class="text-secondary mb-0" style="font-size: 13px;">
                  x {{ item.count }}
                </p>
              </div>
            </div>
          </div>
          
          <div class="card-footer d-flex justify-content-between align-items-center" style="background: var(--white-color);">
            <div>
              <span class="text-secondary">共 {{ order.totalCount }} 件商品</span>
            </div>
            <div class="d-flex align-items-center gap-3">
              <div>
                <span class="text-secondary">订单金额：</span>
                <span style="font-size: 20px; font-weight: 700; color: var(--theme-color-accent);">
                  ¥{{ order.totalAmount }}
                </span>
              </div>
              <router-link :to="'/orders/' + order.id" class="btn btn-outline-primary btn-sm">
                查看详情
              </router-link>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <MallFooter />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'
import { getOrders } from '@/api/order'

const loading = ref(true)
const orders = ref([])

onMounted(async () => {
  try {
    const res = await getOrders()
    orders.value = res.data || []
  } catch (error) {
    console.error('加载订单列表失败:', error)
  } finally {
    loading.value = false
  }
})

const getItemImage = (item) => {
  if (item.skuImage) {
    return '/res' + item.skuImage
  }
  return '/default-goods.png'
}

const getOrderStateText = (state) => {
  const stateMap = {
    10: '待支付',
    20: '已支付',
    30: '已发货',
    40: '已收货',
    50: '已完成',
    60: '已取消'
  }
  return stateMap[state] || '未知状态'
}

const getOrderStateClass = (state) => {
  if (state === 10) return 'bg-warning'
  if (state === 60) return 'bg-secondary'
  if (state === 50) return 'bg-success'
  return 'bg-info'
}
</script>

<style scoped>
</style>
