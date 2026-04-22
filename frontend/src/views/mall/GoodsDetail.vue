<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container" v-if="goods">
      <nav aria-label="breadcrumb" style="margin: 20px 0;">
        <ol class="breadcrumb">
          <li class="breadcrumb-item"><router-link to="/">首页</router-link></li>
          <li class="breadcrumb-item"><router-link to="/goods">商品列表</router-link></li>
          <li class="breadcrumb-item active" aria-current="page">{{ goods.name }}</li>
        </ol>
      </nav>
      
      <div class="row g-4">
        <div class="col-md-6">
          <div class="card p-3">
            <img 
              :src="currentImage" 
              class="img-fluid rounded" 
              style="height: 400px; object-fit: contain; width: 100%;"
            />
            <div class="d-flex gap-2 mt-3" style="overflow-x: auto;">
              <img 
                v-for="(img, index) in allImages" 
                :key="index"
                :src="img" 
                class="rounded"
                :class="{ 'border border-primary': currentImage === img }"
                style="width: 80px; height: 80px; object-fit: cover; cursor: pointer; flex-shrink: 0;"
                @click="currentImage = img"
              />
            </div>
          </div>
        </div>
        
        <div class="col-md-6">
          <div class="card p-4 h-100">
            <h2 style="font-weight: 600; margin-bottom: 16px;">{{ goods.name }}</h2>
            
            <div class="mb-4 p-3 rounded" style="background: var(--theme-color-light);">
              <div class="d-flex align-items-end gap-3">
                <span class="text-secondary" style="font-size: 14px;">现价</span>
                <span style="font-size: 32px; font-weight: 700; color: var(--theme-color-accent);">
                  ¥{{ currentSku?.currentPrice }}
                </span>
                <span v-if="currentSku?.originalPrice > currentSku?.currentPrice" class="text-secondary" style="text-decoration: line-through;">
                  ¥{{ currentSku?.originalPrice }}
                </span>
              </div>
            </div>
            
            <div class="mb-3">
              <span class="text-secondary">商品编号：</span>
              <span>{{ goods.goodsNo }}</span>
            </div>
            
            <div class="mb-3">
              <span class="text-secondary">产地：</span>
              <span>{{ goods.productionPlace }}</span>
            </div>
            
            <div class="mb-3">
              <span class="text-secondary">店铺：</span>
              <router-link :to="'/shop/' + goods.belongShopId" style="color: var(--theme-color-primary);">
                {{ goods.belongShop?.name }}
              </router-link>
            </div>
            
            <div class="mb-4" v-if="goods.goodsSkuList?.length > 1">
              <span class="text-secondary mb-2 d-block">规格：</span>
              <div class="d-flex flex-wrap gap-2">
                <button 
                  v-for="(sku, index) in goods.goodsSkuList" 
                  :key="sku.id"
                  type="button"
                  class="btn btn-sm"
                  :class="currentSku?.id === sku.id ? 'btn-primary' : 'btn-outline-secondary'"
                  @click="currentSku = sku"
                >
                  {{ sku.remark || ('规格 ' + (index + 1)) }}
                </button>
              </div>
            </div>
            
            <div class="mb-4">
              <span class="text-secondary mb-2 d-block">数量：</span>
              <div class="input-group" style="width: 150px;">
                <button class="btn btn-outline-secondary" type="button" @click="quantity = Math.max(1, quantity - 1)">
                  <i class="fas fa-minus"></i>
                </button>
                <input type="number" class="form-control text-center" v-model.number="quantity" min="1" />
                <button class="btn btn-outline-secondary" type="button" @click="quantity++">
                  <i class="fas fa-plus"></i>
                </button>
              </div>
              <span v-if="currentSku" class="text-secondary ms-3" style="font-size: 13px;">
                库存 {{ currentSku.inventory }} 件
              </span>
            </div>
            
            <div class="d-flex gap-3">
              <button class="btn btn-primary btn-lg flex-grow-1" @click="addToCart">
                <i class="fas fa-shopping-cart"></i> 加入购物车
              </button>
              <button class="btn btn-outline-primary btn-lg flex-grow-1" @click="buyNow">
                立即购买
              </button>
            </div>
          </div>
        </div>
      </div>
      
      <div class="card mt-4">
        <div class="card-header" style="background: var(--white-color); font-weight: 600;">
          商品详情
        </div>
        <div class="card-body">
          <div v-html="goodsDescription" style="max-width: 100%; overflow-x: auto;"></div>
        </div>
      </div>
      
      <div class="card mt-4" v-if="reviews.length > 0">
        <div class="card-header" style="background: var(--white-color); font-weight: 600;">
          用户评价 ({{ reviews.length }})
        </div>
        <div class="card-body">
          <div v-for="review in reviews" :key="review.id" class="mb-4 pb-4" style="border-bottom: 1px solid var(--border-color);">
            <div class="d-flex align-items-center gap-3 mb-2">
              <img :src="review.user?.avatar || '/default-avatar.png'" class="rounded-circle" style="width: 40px; height: 40px; object-fit: cover;" />
              <div>
                <div style="font-weight: 600;">{{ review.user?.nickname || '用户' }}</div>
                <div class="text-secondary" style="font-size: 12px;">
                  <i v-for="i in 5" :key="i" class="fas fa-star" :class="i <= review.rating ? 'text-warning' : 'text-secondary'"></i>
                  <span class="ms-2">{{ review.createAt }}</span>
                </div>
              </div>
            </div>
            <p class="mb-0">{{ review.comment }}</p>
          </div>
        </div>
      </div>
    </div>
    
    <div class="container text-center py-5" v-else>
      <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
        <span class="visually-hidden">Loading...</span>
      </div>
      <p class="mt-3 text-secondary">加载中...</p>
    </div>
    
    <MallFooter />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'
import { getGoodsById } from '@/api/goods'
import { useCartStore } from '@/stores/cart'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const cartStore = useCartStore()
const userStore = useUserStore()

const goods = ref(null)
const currentSku = ref(null)
const currentImage = ref('')
const quantity = ref(1)
const reviews = ref([])

const allImages = computed(() => {
  const images = []
  if (goods.value?.goodsSkuList) {
    for (const sku of goods.value.goodsSkuList) {
      if (sku.goodsSkuImgList) {
        for (const img of sku.goodsSkuImgList) {
          if (img.image && !images.includes('/res' + img.image)) {
            images.push('/res' + img.image)
          }
        }
      }
    }
  }
  return images.length > 0 ? images : ['/default-goods.png']
})

const goodsDescription = computed(() => {
  return goods.value?.description?.descriptionContent || '<p class="text-secondary">暂无商品描述</p>'
})

onMounted(async () => {
  const goodsId = route.params.id
  try {
    const res = await getGoodsById(goodsId)
    goods.value = res.data
    if (goods.value?.goodsSkuList?.length > 0) {
      currentSku.value = goods.value.goodsSkuList[0]
    }
    if (allImages.value.length > 0) {
      currentImage.value = allImages.value[0]
    }
  } catch (error) {
    console.error('加载商品详情失败:', error)
  }
})

const addToCart = async () => {
  if (!userStore.isLoggedIn) {
    router.push('/login')
    return
  }
  
  if (!currentSku.value) {
    alert('请选择商品规格')
    return
  }
  
  try {
    await cartStore.addItem(currentSku.value.id, quantity.value)
    alert('已添加到购物车')
  } catch (error) {
    alert('添加失败：' + error.message)
  }
}

const buyNow = async () => {
  if (!userStore.isLoggedIn) {
    router.push('/login')
    return
  }
  
  if (!currentSku.value) {
    alert('请选择商品规格')
    return
  }
  
  try {
    await cartStore.addItem(currentSku.value.id, quantity.value)
    router.push('/order-confirm')
  } catch (error) {
    alert('操作失败：' + error.message)
  }
}
</script>

<style scoped>
</style>
