<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <h2 style="margin: 30px 0 20px; font-weight: 600;">
        <i class="fas fa-shopping-cart" style="color: var(--theme-color-primary);"></i>
        我的购物车
      </h2>
      
      <div v-if="cartStore.cartItems.length === 0" class="text-center py-5">
        <i class="fas fa-shopping-cart" style="font-size: 64px; color: var(--text-color-light);"></i>
        <h3 class="mt-3 text-secondary">购物车是空的</h3>
        <p class="text-secondary mt-2">快去选购心仪的商品吧！</p>
        <router-link to="/" class="btn btn-primary mt-3">
          <i class="fas fa-shopping-bag"></i> 去逛逛
        </router-link>
      </div>
      
      <div v-else>
        <div class="card mb-4">
          <div class="card-header d-flex justify-content-between align-items-center" style="background: var(--white-color);">
            <div class="form-check">
              <input 
                type="checkbox" 
                class="form-check-input" 
                :checked="isAllSelected"
                @change="toggleSelectAll"
                id="selectAll"
              />
              <label class="form-check-label" for="selectAll">
                全选 ({{ cartStore.cartItems.length }})
              </label>
            </div>
            <button class="btn btn-sm btn-outline-danger" @click="clearSelected">
              <i class="fas fa-trash"></i> 删除选中
            </button>
          </div>
          
          <div class="card-body p-0">
            <div 
              v-for="(item, index) in cartStore.cartItems" 
              :key="item.id"
              class="d-flex align-items-center p-3" 
              style="border-bottom: 1px solid var(--border-color);"
            >
              <div class="form-check me-3">
                <input 
                  type="checkbox" 
                  class="form-check-input"
                  :checked="selectedItems.includes(item.id)"
                  @change="toggleSelectItem(item.id)"
                  :id="'item-' + index"
                />
              </div>
              
              <img 
                :src="getItemImage(item)" 
                class="rounded"
                style="width: 100px; height: 100px; object-fit: cover; margin-right: 16px;"
              />
              
              <div class="flex-grow-1">
                <h5 style="font-size: 16px; font-weight: 600; margin-bottom: 8px;">
                  {{ item.goods?.name }}
                </h5>
                <p class="text-secondary mb-2" style="font-size: 13px;">
                  {{ item.goodsSku?.remark || '默认规格' }}
                </p>
                <p style="font-size: 18px; font-weight: 700; color: var(--theme-color-accent);">
                  ¥{{ item.goodsSku?.currentPrice }}
                </p>
              </div>
              
              <div class="d-flex align-items-center gap-3">
                <div class="input-group" style="width: 120px;">
                  <button 
                    class="btn btn-outline-secondary btn-sm" 
                    type="button"
                    @click="updateQuantity(item.id, Math.max(1, item.count - 1))"
                  >
                    <i class="fas fa-minus"></i>
                  </button>
                  <input 
                    type="number" 
                    class="form-control form-control-sm text-center"
                    :value="item.count"
                    @change="updateQuantity(item.id, parseInt($event.target.value) || 1)"
                    min="1"
                  />
                  <button 
                    class="btn btn-outline-secondary btn-sm" 
                    type="button"
                    @click="updateQuantity(item.id, item.count + 1)"
                  >
                    <i class="fas fa-plus"></i>
                  </button>
                </div>
                
                <div style="width: 100px; text-align: right;">
                  <span style="font-size: 18px; font-weight: 700; color: var(--theme-color-accent);">
                    ¥{{ (item.goodsSku?.currentPrice * item.count).toFixed(2) }}
                  </span>
                </div>
                
                <button class="btn btn-sm btn-outline-danger" @click="removeItem(item.id)">
                  <i class="fas fa-trash"></i>
                </button>
              </div>
            </div>
          </div>
        </div>
        
        <div class="card sticky-bottom">
          <div class="card-body d-flex justify-content-between align-items-center">
            <div>
              <span class="text-secondary">已选 {{ selectedItems.length }} 件商品</span>
            </div>
            <div class="d-flex align-items-center gap-4">
              <div>
                <span class="text-secondary">合计：</span>
                <span style="font-size: 24px; font-weight: 700; color: var(--theme-color-accent);">
                  ¥{{ selectedTotal.toFixed(2) }}
                </span>
              </div>
              <button 
                class="btn btn-primary btn-lg px-5"
                :disabled="selectedItems.length === 0"
                @click="goCheckout"
              >
                结算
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

const router = useRouter()
const cartStore = useCartStore()

const selectedItems = ref([])

const isAllSelected = computed(() => {
  return selectedItems.value.length === cartStore.cartItems.length && cartStore.cartItems.length > 0
})

const selectedTotal = computed(() => {
  let total = 0
  for (const item of cartStore.cartItems) {
    if (selectedItems.value.includes(item.id)) {
      total += (item.goodsSku?.currentPrice || 0) * item.count
    }
  }
  return total
})

onMounted(() => {
  cartStore.fetchCart()
})

const getItemImage = (item) => {
  if (item.goodsSku?.goodsSkuImgList?.[0]?.image) {
    return '/res' + item.goodsSku.goodsSkuImgList[0].image
  }
  return '/default-goods.png'
}

const toggleSelectAll = () => {
  if (isAllSelected.value) {
    selectedItems.value = []
  } else {
    selectedItems.value = cartStore.cartItems.map(item => item.id)
  }
}

const toggleSelectItem = (itemId) => {
  const index = selectedItems.value.indexOf(itemId)
  if (index > -1) {
    selectedItems.value.splice(index, 1)
  } else {
    selectedItems.value.push(itemId)
  }
}

const updateQuantity = async (itemId, count) => {
  if (count < 1) count = 1
  await cartStore.updateCount(itemId, count)
}

const removeItem = async (itemId) => {
  if (confirm('确定要删除该商品吗？')) {
    await cartStore.removeItem(itemId)
    const index = selectedItems.value.indexOf(itemId)
    if (index > -1) {
      selectedItems.value.splice(index, 1)
    }
  }
}

const clearSelected = () => {
  if (selectedItems.value.length === 0) {
    alert('请选择要删除的商品')
    return
  }
  if (confirm('确定要删除选中的商品吗？')) {
    for (const itemId of [...selectedItems.value]) {
      cartStore.removeItem(itemId)
    }
    selectedItems.value = []
  }
}

const goCheckout = () => {
  if (selectedItems.value.length === 0) {
    alert('请选择要结算的商品')
    return
  }
  router.push('/order-confirm')
}
</script>

<style scoped>
.sticky-bottom {
  position: sticky;
  bottom: 0;
  z-index: 100;
}
</style>
