<template>
  <div class="admin-section">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="admin-section-title mb-0" style="border: none; padding: 0; margin: 0;">
        <i class="fas fa-box" style="color: var(--theme-color-primary);"></i>
        商品管理
      </h3>
      <button class="btn btn-primary btn-sm" @click="showAddModal = true">
        <i class="fas fa-plus"></i> 添加商品
      </button>
    </div>
    
    <div v-if="loading" class="text-center py-5">
      <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
        <span class="visually-hidden">Loading...</span>
      </div>
    </div>
    
    <div v-else class="table-responsive">
      <table class="data-table">
        <thead>
          <tr>
            <th>商品图片</th>
            <th>商品编号</th>
            <th>商品名称</th>
            <th>产地</th>
            <th>价格</th>
            <th>库存</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="goods in goodsList" :key="goods.id">
            <td>
              <img 
                :src="getGoodsImage(goods)" 
                style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;"
              />
            </td>
            <td>{{ goods.goodsNo }}</td>
            <td>{{ goods.name }}</td>
            <td>{{ goods.productionPlace }}</td>
            <td style="color: var(--theme-color-accent); font-weight: 600;">
              ¥{{ goods.goodsSkuList?.[0]?.currentPrice || '-' }}
            </td>
            <td>{{ goods.goodsSkuList?.[0]?.inventory || 0 }}</td>
            <td>
              <div class="action-btns">
                <button class="btn btn-sm btn-outline-primary" @click="editGoods(goods)">
                  <i class="fas fa-edit"></i> 编辑
                </button>
                <button class="btn btn-sm btn-outline-danger" @click="deleteGoods(goods.id)">
                  <i class="fas fa-trash"></i> 删除
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const loading = ref(true)
const goodsList = ref([])
const showAddModal = ref(false)

onMounted(() => {
  goodsList.value = [
    {
      id: 'G001',
      goodsNo: 'GG0000002',
      name: '耐克男子 Air Max 运动鞋',
      productionPlace: '辽宁盘锦',
      goodsSkuList: [
        { currentPrice: 200, inventory: 300 }
      ]
    },
    {
      id: 'G002',
      goodsNo: 'GG0000001',
      name: '韩都衣舍女士碎花连衣裙',
      productionPlace: '辽宁大连',
      goodsSkuList: [
        { currentPrice: 259, inventory: 308 }
      ]
    },
    {
      id: 'G003',
      goodsNo: '641271614816',
      name: '七匹狼男士商务休闲裤',
      productionPlace: '辽宁沈阳',
      goodsSkuList: [
        { currentPrice: 109, inventory: 231 }
      ]
    }
  ]
  loading.value = false
})

const getGoodsImage = (goods) => {
  return '/default-goods.png'
}

const editGoods = (goods) => {
  alert('编辑商品功能：' + goods.name)
}

const deleteGoods = (id) => {
  if (!confirm('确定要删除该商品吗？')) return
  
  const index = goodsList.value.findIndex(g => g.id === id)
  if (index > -1) {
    goodsList.value.splice(index, 1)
  }
}
</script>

<style scoped>
</style>
