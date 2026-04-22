<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container" v-if="order">
      <nav aria-label="breadcrumb" style="margin: 20px 0;">
        <ol class="breadcrumb">
          <li class="breadcrumb-item"><router-link to="/">首页</router-link></li>
          <li class="breadcrumb-item"><router-link to="/orders">我的订单</router-link></li>
          <li class="breadcrumb-item active">订单详情</li>
        </ol>
      </nav>
      
      <div class="card mb-4">
        <div class="card-header d-flex justify-content-between align-items-center" style="background: var(--white-color);">
          <div>
            <span class="text-secondary">订单号：</span>
            <span style="font-weight: 600;">{{ order.orderNo }}</span>
          </div>
          <span :class="['badge', getOrderStateClass(order.orderState)]" style="font-size: 14px; padding: 8px 16px;">
            {{ getOrderStateText(order.orderState) }}
          </span>
        </div>
      </div>
      
      <div class="row g-4">
        <div class="col-md-8">
          <div class="card mb-4">
            <div class="card-header" style="background: var(--white-color); font-weight: 600;">
              <i class="fas fa-map-marker-alt text-primary"></i> 收货地址
            </div>
            <div class="card-body">
              <p style="font-weight: 600; margin-bottom: 8px;">
                {{ order.address?.province }} {{ order.address?.city }} 
                {{ order.address?.district }} {{ order.address?.detailAddress }}
              </p>
            </div>
          </div>
          
          <div class="card">
            <div class="card-header" style="background: var(--white-color); font-weight: 600;">
              <i class="fas fa-shopping-bag text-primary"></i> 商品清单
            </div>
            <div class="card-body p-0">
              <div 
                v-for="(item, index) in order.orderItems" 
                :key="item.id"
                class="d-flex align-items-center p-3"
                :style="index < order.orderItems.length - 1 ? 'border-bottom: 1px solid var(--border-color);' : ''"
              >
                <img 
                  :src="getItemImage(item)" 
                  class="rounded"
                  style="width: 100px; height: 100px; object-fit: cover; margin-right: 16px;"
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
          </div>
        </div>
        
        <div class="col-md-4">
          <div class="card sticky-top" style="top: 100px;">
            <div class="card-header" style="background: var(--white-color); font-weight: 600;">
              <i class="fas fa-receipt text-primary"></i> 订单信息
            </div>
            <div class="card-body">
              <div class="d-flex justify-content-between mb-3">
                <span class="text-secondary">商品金额</span>
                <span>¥{{ order.totalAmount }}</span>
              </div>
              <div class="d-flex justify-content-between mb-3">
                <span class="text-secondary">运费</span>
                <span>¥0.00</span>
              </div>
              <hr />
              <div class="d-flex justify-content-between align-items-center mb-4">
                <span style="font-weight: 600;">应付金额</span>
                <span style="font-size: 24px; font-weight: 700; color: var(--theme-color-accent);">
                  ¥{{ order.totalAmount }}
                </span>
              </div>
              
              <div v-if="order.orderState === 10" class="d-grid gap-2">
                <button class="btn btn-primary">
                  <i class="fas fa-credit-card"></i> 立即支付
                </button>
                <button class="btn btn-outline-danger">
                  <i class="fas fa-times"></i> 取消订单
                </button>
              </div>
              
              <div v-else-if="order.orderState === 30" class="d-grid">
                <button class="btn btn-primary">
                  <i class="fas fa-check"></i> 确认收货
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <div class="container text-center py-5" v-else>
      <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
        <span class="visually-hidden">Loading...</span>
      </div>
    </div>
    
    <MallFooter />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'

const route = useRoute()

const order = ref(null)

onMounted(() => {
  order.value = {
    id: route.params.id,
    orderNo: 'ORD20240101120000',
    totalAmount: 599.00,
    totalCount: 2,
    orderState: 20,
    createAt: '2024-01-01 12:00:00',
    address: {
      province: '辽宁',
      city: '大连',
      district: '沙河口区',
      detailAddress: '东软信息学院软件园校区'
    },
    orderItems: [
      {
        id: '1',
        goodsName: '耐克男子 Air Max 运动鞋',
        skuRemark: '颜色：白色',
        skuImage: '/default-goods.png',
        currentPrice: 200,
        count: 2
      }
    ]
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
