<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <div id="homeBanner" class="carousel slide home-banner" data-bs-ride="carousel">
        <div class="carousel-indicators">
          <button 
            v-for="(banner, index) in banners" 
            :key="index"
            type="button" 
            :data-bs-target="'#homeBanner'" 
            :data-bs-slide-to="index"
            :class="{ active: index === 0 }"
            :aria-current="index === 0 ? 'true' : 'false'"
            :aria-label="'Slide ' + (index + 1)"
          ></button>
        </div>
        <div class="carousel-inner">
          <div 
            v-for="(banner, index) in banners" 
            :key="index"
            :class="{ 'carousel-item': true, 'active': index === 0 }"
          >
            <img :src="banner" class="home-banner-img" />
          </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#homeBanner" data-bs-slide="prev">
          <span class="carousel-control-prev-icon" aria-hidden="true"></span>
          <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#homeBanner" data-bs-slide="next">
          <span class="carousel-control-next-icon" aria-hidden="true"></span>
          <span class="visually-hidden">Next</span>
        </button>
      </div>
      
      <div class="area-title">热门服装店</div>
      <div class="shop-area">
        <router-link 
          v-for="shop in shops" 
          :key="shop.id" 
          :to="'/shop/' + shop.id" 
          class="shop-item"
        >
          <img :src="'/res' + shop.logo" class="shop-image" />
          <div class="shop-name">{{ shop.name }}</div>
        </router-link>
      </div>
      
      <div class="area-title">新款服装</div>
      <div class="goods-area row g-4">
        <div 
          v-for="goods in goodsList" 
          :key="goods.id" 
          class="col-md-4 col-sm-6 mb-4 d-flex justify-content-center"
        >
          <div class="card h-100 w-100">
            <img 
              :src="getGoodsImage(goods)" 
              class="card-img-top" 
              :alt="goods.name"
              style="height: 220px; object-fit: cover;"
            />
            <div class="card-body d-flex flex-column">
              <h5 class="card-title">{{ goods.name }}</h5>
              <p class="card-text">
                <strong style="color: var(--theme-color-accent); font-size: 20px;">
                  ¥{{ goods.goodsSkuList?.[0]?.currentPrice }}
                </strong>
              </p>
              <p class="card-text text-secondary">产地：{{ goods.productionPlace }}</p>
              <p class="card-text text-secondary">店铺：{{ goods.belongShop?.name }}</p>
              <router-link 
                :to="'/goods/' + goods.id" 
                class="btn btn-outline-primary mt-auto"
              >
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
import { getNewGoods } from '@/api/goods'
import { getHotShops } from '@/api/shop'
import { useCartStore } from '@/stores/cart'

const banners = ref([
  '/res/imges/img.png',
  '/res/imges/img_1.png',
  '/res/imges/img_2.png'
])

const shops = ref([])
const goodsList = ref([])

const cartStore = useCartStore()

onMounted(async () => {
  try {
    const [shopsRes, goodsRes] = await Promise.all([
      getHotShops(),
      getNewGoods()
    ])
    shops.value = shopsRes.data || []
    goodsList.value = goodsRes.data || []
  } catch (error) {
    console.error('加载首页数据失败:', error)
  }
  
  if (cartStore.isLoggedIn) {
    cartStore.fetchCart()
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
