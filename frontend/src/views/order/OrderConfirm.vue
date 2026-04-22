<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <h2 style="margin: 30px 0 20px; font-weight: 600;">
        <i class="fas fa-check-circle" style="color: var(--theme-color-primary);"></i>
        确认订单
      </h2>
      
      <div class="row g-4">
        <div class="col-md-8">
          <div class="card mb-4">
            <div class="card-header" style="background: var(--white-color); font-weight: 600;">
              <i class="fas fa-map-marker-alt text-primary"></i> 收货地址
            </div>
            <div class="card-body">
              <div v-if="selectedAddress" class="p-3 rounded" style="background: var(--theme-color-light);">
                <p style="font-weight: 600; margin-bottom: 8px;">
                  {{ selectedAddress.province }} {{ selectedAddress.city }} {{ selectedAddress.district }} {{ selectedAddress.detailAddress }}
                </p>
              </div>
              
              <div v-else-if="addresses.length > 0" class="mb-3">
                <label class="text-secondary mb-2 d-block">请选择收货地址：</label>
                <div class="list-group">
                  <label 
                    v-for="addr in addresses" 
                    :key="addr.id"
                    class="list-group-item"
                    style="cursor: pointer;"
                  >
                    <input 
                      type="radio" 
                      class="me-2"
                      v-model="selectedAddressId"
                      :value="addr.id"
                    />
                    <span>{{ addr.province }} {{ addr.city }} {{ addr.district }} {{ addr.detailAddress }}</span>
                  </label>
                </div>
              </div>
              
              <div v-else class="text-center py-3">
                <p class="text-secondary mb-3">暂无收货地址，请先添加</p>
                <router-link to="/address" class="btn btn-outline-primary btn-sm">
                  <i class="fas fa-plus"></i> 添加收货地址
                </router-link>
              </div>
            </div>
          </div>
          
          <div class="card">
            <div class="card-header" style="background: var(--white-color); font-weight: 600;">
              <i class="fas fa-shopping-bag text-primary"></i> 商品清单
            </div>
            <div class="card-body p-0">
              <div 
                v-for="(item, index) in cartItems" 
                :key="item.id"
                class="d-flex align-items-center p-3"
                :style="index < cartItems.length - 1 ? 'border-bottom: 1px solid var(--border-color);' : ''"
              >
                <img 
                  :src="getItemImage(item)" 
                  class="rounded"
                  style="width: 80px; height: 80px; object-fit: cover; margin-right: 16px;"
                />
                <div class="flex-grow-1">
                  <h5 style="font-size: 14px; font-weight: 600; margin-bottom: 4px;">
                    {{ item.goods?.name }}
                  </h5>
                  <p class="text-secondary mb-0" style="font-size: 12px;">
                    {{ item.goodsSku?.remark || '默认规格' }}
                  </p>
                </div>
                <div style="text-align: right;">
                  <p style="font-weight: 600; margin-bottom: 4px;">
                    ¥{{ item.goodsSku?.currentPrice }}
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
              <i class="fas fa-calculator text-primary"></i> 订单摘要
            </div>
            <div class="card-body">
              <div class="d-flex justify-content-between mb-3">
                <span class="text-secondary">商品总数</span>
                <span>{{ cartStore.totalCount }} 件</span>
              </div>
              <div class="d-flex justify-content-between mb-3">
                <span class="text-secondary">商品金额</span>
                <span>¥{{ cartStore.totalAmount.toFixed(2) }}</span>
              </div>
              <div class="d-flex justify-content-between mb-3">
                <span class="text-secondary">运费</span>
                <span>¥0.00</span>
              </div>
              <hr />
              <div class="d-flex justify-content-between align-items-center">
                <span style="font-weight: 600;">应付金额</span>
                <span style="font-size: 24px; font-weight: 700; color: var(--theme-color-accent);">
                  ¥{{ cartStore.totalAmount.toFixed(2) }}
                </span>
              </div>
              
              <button 
                class="btn btn-primary w-100 mt-4 py-3"
                style="font-size: 16px; font-weight: 600;"
                :disabled="loading || !selectedAddress"
                @click="submitOrder"
              >
                <i v-if="loading" class="fas fa-spinner fa-spin"></i>
                <span v-else>提交订单</span>
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <MallFooter />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'
import { useCartStore } from '@/stores/cart'
import { getAddresses } from '@/api/address'
import { createOrder } from '@/api/order'

const router = useRouter()
const cartStore = useCartStore()

const addresses = ref([])
const selectedAddressId = ref('')
const loading = ref(false)

const cartItems = computed(() => cartStore.cartItems)

const selectedAddress = computed(() => {
  if (!selectedAddressId.value && addresses.value.length > 0) {
    selectedAddressId.value = addresses.value[0].id
  }
  return addresses.value.find(addr => addr.id === selectedAddressId.value)
})

onMounted(async () => {
  await cartStore.fetchCart()
  
  if (cartItems.value.length === 0) {
    router.push('/cart')
    return
  }
  
  try {
    const res = await getAddresses()
    addresses.value = res.data || []
  } catch (error) {
    console.error('加载收货地址失败:', error)
  }
})

const getItemImage = (item) => {
  if (item.goodsSku?.goodsSkuImgList?.[0]?.image) {
    return '/res' + item.goodsSku.goodsSkuImgList[0].image
  }
  return '/default-goods.png'
}

const submitOrder = async () => {
  if (!selectedAddress.value) {
    alert('请选择收货地址')
    return
  }
  
  loading.value = true
  
  try {
    const orderItems = cartItems.value.map(item => ({
      goodsId: item.goods?.id,
      skuId: item.goodsSku?.id,
      goodsName: item.goods?.name,
      skuRemark: item.goodsSku?.remark,
      skuImage: item.goodsSku?.goodsSkuImgList?.[0]?.image,
      currentPrice: item.goodsSku?.currentPrice,
      count: item.count
    }))
    
    const orderData = {
      addressId: selectedAddress.value.id,
      totalAmount: cartStore.totalAmount,
      totalCount: cartStore.totalCount,
      items: orderItems
    }
    
    const res = await createOrder(orderData)
    cartStore.clearCart()
    router.push(`/orders/${res.data.id}`)
  } catch (error) {
    alert('提交订单失败：' + error.message)
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
</style>
