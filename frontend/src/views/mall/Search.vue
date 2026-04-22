<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <h2 style="margin: 30px 0 20px; font-weight: 600;">
        <i class="fas fa-search" style="color: var(--theme-color-primary);"></i>
        搜索结果
        <span v-if="keyword" class="text-secondary" style="font-size: 16px; font-weight: normal;">
          ："{{ keyword }}"
        </span>
      </h2>
      
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
          <span class="visually-hidden">Loading...</span>
        </div>
      </div>
      
      <div v-else-if="goodsList.length === 0" class="text-center py-5">
        <i class="fas fa-search" style="font-size: 64px; color: var(--text-color-light);"></i>
        <h3 class="mt-3 text-secondary">未找到相关商品</h3>
        <p class="text-secondary mt-2">请尝试其他关键词</p>
        <router-link to="/" class="btn btn-primary mt-3">
          <i class="fas fa-home"></i> 返回首页
        </router-link>
      </div>
      
      <div v-else>
        <p class="text-secondary mb-3">共找到 {{ goodsList.length }} 件商品</p>
        <div class="row g-4">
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
    </div>
    
    <MallFooter />
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'
import { searchGoods } from '@/api/goods'

const route = useRoute()

const keyword = computed(() => route.query.keyword || '')
const goodsList = ref([])
const loading = ref(true)

const fetchSearch = async () => {
  if (!keyword.value) {
    goodsList.value = []
    loading.value = false
    return
  }
  
  loading.value = true
  try {
    const res = await searchGoods(keyword.value)
    goodsList.value = res.data || []
  } catch (error) {
    console.error('搜索失败:', error)
  } finally {
    loading.value = false
  }
}

onMounted(fetchSearch)
watch(keyword, fetchSearch)

const getGoodsImage = (goods) => {
  if (goods.goodsSkuList?.[0]?.goodsSkuImgList?.[0]?.image) {
    return '/res' + goods.goodsSkuList[0].goodsSkuImgList[0].image
  }
  return '/default-goods.png'
}
</script>

<style scoped>
</style>
