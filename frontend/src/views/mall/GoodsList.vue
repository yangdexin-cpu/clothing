<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <h2 style="margin: 30px 0 20px; font-weight: 600;">
        <i class="fas fa-box" style="color: var(--theme-color-primary);"></i>
        全部商品
      </h2>
      
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
          <span class="visually-hidden">Loading...</span>
        </div>
      </div>
      
      <div v-else-if="goodsList.length === 0" class="text-center py-5">
        <i class="fas fa-box-open" style="font-size: 64px; color: var(--text-color-light);"></i>
        <h3 class="mt-3 text-secondary">暂无商品</h3>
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
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'
import { getAllGoods } from '@/api/goods'

const loading = ref(true)
const goodsList = ref([])

onMounted(async () => {
  try {
    const res = await getAllGoods()
    goodsList.value = res.data || []
  } catch (error) {
    console.error('加载商品列表失败:', error)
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
