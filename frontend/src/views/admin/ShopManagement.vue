<template>
  <div class="admin-section">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="admin-section-title mb-0" style="border: none; padding: 0; margin: 0;">
        <i class="fas fa-store" style="color: var(--theme-color-primary);"></i>
        店铺管理
      </h3>
      <button class="btn btn-primary btn-sm" @click="showAddModal = true">
        <i class="fas fa-plus"></i> 添加店铺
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
            <th>店铺Logo</th>
            <th>店铺名称</th>
            <th>联系电话</th>
            <th>营业时间</th>
            <th>状态</th>
            <th>营业状态</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="shop in shops" :key="shop.id">
            <td>
              <img 
                :src="'/res' + shop.logo" 
                style="width: 50px; height: 50px; object-fit: cover; border-radius: 50%;"
              />
            </td>
            <td>
              {{ shop.name }}
              <span v-if="shop.isSelfSupport" class="badge bg-primary ms-2">自营</span>
            </td>
            <td>{{ shop.phone }}</td>
            <td>{{ shop.businessTime || '-' }}</td>
            <td>
              <span :class="['badge', getCheckStateClass(shop.checkState)]">
                {{ getCheckStateText(shop.checkState) }}
              </span>
            </td>
            <td>
              <span :class="['badge', shop.businessState === 20 ? 'badge-success' : 'badge-secondary']">
                {{ shop.businessState === 20 ? '营业中' : '已打烊' }}
              </span>
            </td>
            <td>
              <div class="action-btns">
                <button class="btn btn-sm btn-outline-primary" @click="editShop(shop)">
                  <i class="fas fa-edit"></i> 编辑
                </button>
                <button class="btn btn-sm btn-outline-danger" @click="deleteShop(shop.id)">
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
const shops = ref([])
const showAddModal = ref(false)

onMounted(() => {
  shops.value = [
    {
      id: 'S001',
      name: '欣欣服装店',
      phone: '17551663496',
      businessTime: '',
      logo: '/shop/logo/img.png',
      isSelfSupport: true,
      checkState: 100,
      businessState: 20
    },
    {
      id: 'S002',
      name: '洋洋服装店',
      phone: '18887277822',
      businessTime: '早八晚五',
      logo: '/shop/logo/img_1.png',
      isSelfSupport: true,
      checkState: 100,
      businessState: 20
    },
    {
      id: 'S003',
      name: '航航服装店',
      phone: '18822197398',
      businessTime: '早八晚五',
      logo: '/shop/logo/img_2.png',
      isSelfSupport: true,
      checkState: 100,
      businessState: 10
    }
  ]
  loading.value = false
})

const getCheckStateText = (state) => {
  const stateMap = {
    0: '未审核',
    10: '已关停',
    100: '审核通过'
  }
  return stateMap[state] || '未知'
}

const getCheckStateClass = (state) => {
  if (state === 100) return 'badge-success'
  if (state === 10) return 'badge-danger'
  return 'badge-warning'
}

const editShop = (shop) => {
  alert('编辑店铺功能：' + shop.name)
}

const deleteShop = (id) => {
  if (!confirm('确定要删除该店铺吗？')) return
  
  const index = shops.value.findIndex(s => s.id === id)
  if (index > -1) {
    shops.value.splice(index, 1)
  }
}
</script>

<style scoped>
</style>
