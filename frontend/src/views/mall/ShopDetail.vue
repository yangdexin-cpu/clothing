<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <div v-if="shop" class="card mb-4 p-4">
        <div class="d-flex align-items-center gap-4">
          <img 
            :src="'/res' + shop.logo" 
            class="rounded-circle"
            style="width: 120px; height: 120px; object-fit: cover; border: 4px solid var(--theme-color-light);"
          />
          <div>
            <h2 style="font-weight: 600; margin-bottom: 8px;">
              {{ shop.name }}
              <span v-if="shop.isSelfSupport" class="badge bg-primary ms-2">自营</span>
            </h2>
            <p class="text-secondary mb-2">{{ shop.description }}</p>
            <p style="font-size: 14px;">
              <i class="fas fa-phone text-secondary me-2"></i>{{ shop.phone }}
              <span v-if="shop.businessTime" class="ms-4">
                <i class="fas fa-clock text-secondary me-2"></i>{{ shop.businessTime }}
              </span>
            </p>
          </div>
        </div>
      </div>
      
      <h3 style="font-weight: 600; margin-bottom: 20px;">
        <i class="fas fa-box text-secondary"></i> 店铺商品
      </h3>
      
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
          <span class="visually-hidden">Loading...</span>
        </div>
      </div>
      
      <div v-else-if="goodsList.length === 0" class="text-center py-5">
        <i class="fas fa-box-open" style="font-size: 64px; color: var(--text-color-light);"></i>
        <h3 class="mt-3 text-secondary">该店铺暂无商品</h3>
      </div>
      
      <div v-else class="row g-4">
        <div 
          v-for="goods in goodsList" 
          :key="goods.id" 
          class="col-md-3 col-sm-4 col-6"
        >
          <div class="card h-100">
            <router-link :to="'/goods/' + goods.id">
              <img 
                :src="getGoodsImage(goods)" 
                class="card-img-top"
                style="height: 200px; object-fit: cover;"
              />
            </router-link>
            <div class="card-body d-flex flex-column">
              <h5 class="card-title" style="font-size: 14px; font-weight: 600;">
                <router-link :to="'/goods/' + goods.id" style="color: inherit;">
                  {{ goods.name }}
                </router-link>
              </h5>
              <p class="card-text text-secondary" style="font-size: 12px;">
                {{ goods.productionPlace }}
              </p>
              <div class="mt-auto">
                <span style="font-size: 18px; font-weight: 700; color: var(--theme-color-accent);">
                  ¥{{ goods.goodsSkuList?.[0]?.currentPrice }}
                </span>
              </div>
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
import { useRoute } from 'vue-router'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'
import { getShopById } from '@/api/shop'
import { getGoodsByShop } from '@/api/goods'

const route = useRoute()

const shop = ref(null)
const goodsList = ref([])
const loading = ref(true)

onMounted(async () => {
  const shopId = route.params.id
  try {
    const [shopRes, goodsRes] = await Promise.all([
      getShopById(shopId),
      getGoodsByShop(shopId)
    ])
    shop.value = shopRes.data
    goodsList.value = goodsRes.data || []
  } catch (error) {
    console.error('加载店铺详情失败:', error)
  } finally {
    loading.value = false
  }
})

const getGoodsImage = (goods) => {
  if (goods.goodsSkuList?.[0]?.goodsSkuImgList?.[0]?.image) {
    return '/res' + goods.goodsSkuList[0].goodsSkuImgList[0].image
  }
  return '/default-goods.png'
}
</script>

<style scoped>
</style>
