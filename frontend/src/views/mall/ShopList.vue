<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <h2 style="margin: 30px 0 20px; font-weight: 600;">
        <i class="fas fa-store" style="color: var(--theme-color-primary);"></i>
        全部店铺
      </h2>
      
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
          <span class="visually-hidden">Loading...</span>
        </div>
      </div>
      
      <div v-else-if="shops.length === 0" class="text-center py-5">
        <i class="fas fa-store-slash" style="font-size: 64px; color: var(--text-color-light);"></i>
        <h3 class="mt-3 text-secondary">暂无店铺</h3>
      </div>
      
      <div v-else class="row g-4">
        <div 
          v-for="shop in shops" 
          :key="shop.id" 
          class="col-md-4 col-sm-6"
        >
          <div class="card h-100">
            <div class="card-body d-flex align-items-center gap-3">
              <img 
                :src="'/res' + shop.logo" 
                class="rounded-circle"
                style="width: 80px; height: 80px; object-fit: cover; border: 3px solid var(--theme-color-light);"
              />
              <div class="flex-grow-1">
                <h5 class="card-title" style="font-weight: 600;">
                  <router-link :to="'/shop/' + shop.id" style="color: inherit;">
                    {{ shop.name }}
                  </router-link>
                </h5>
                <p class="card-text text-secondary" style="font-size: 13px; margin-bottom: 4px;">
                  {{ shop.description || '暂无描述' }}
                </p>
                <p class="card-text" style="font-size: 12px;">
                  <i class="fas fa-phone text-secondary"></i> {{ shop.phone }}
                </p>
              </div>
            </div>
            <div class="card-footer text-center" style="background: var(--white-color); border-top: 1px solid var(--border-color);">
              <router-link :to="'/shop/' + shop.id" class="btn btn-outline-primary btn-sm">
                <i class="fas fa-eye"></i> 进入店铺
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
import { getAllShops } from '@/api/shop'

const loading = ref(true)
const shops = ref([])

onMounted(async () => {
  try {
    const res = await getAllShops()
    shops.value = res.data || []
  } catch (error) {
    console.error('加载店铺列表失败:', error)
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
</style>
