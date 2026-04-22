<template>
  <div>
    <MallHeader />
    
    <div class="mall-body container">
      <div class="d-flex justify-content-between align-items-center" style="margin: 30px 0 20px;">
        <h2 style="font-weight: 600; margin: 0;">
          <i class="fas fa-map-marker-alt" style="color: var(--theme-color-primary);"></i>
          收货地址管理
        </h2>
        <button class="btn btn-primary" @click="showAddModal = true">
          <i class="fas fa-plus"></i> 添加地址
        </button>
      </div>
      
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border" role="status" style="color: var(--theme-color-primary);">
          <span class="visually-hidden">Loading...</span>
        </div>
      </div>
      
      <div v-else-if="addresses.length === 0" class="text-center py-5">
        <i class="fas fa-map-marker-alt" style="font-size: 64px; color: var(--text-color-light);"></i>
        <h3 class="mt-3 text-secondary">暂无收货地址</h3>
        <button class="btn btn-primary mt-3" @click="showAddModal = true">
          <i class="fas fa-plus"></i> 添加收货地址
        </button>
      </div>
      
      <div v-else class="row g-4">
        <div v-for="addr in addresses" :key="addr.id" class="col-md-6">
          <div class="card h-100">
            <div class="card-body">
              <h5 class="card-title" style="font-weight: 600;">
                {{ addr.province }} {{ addr.city }} {{ addr.district }}
              </h5>
              <p class="card-text text-secondary">{{ addr.detailAddress }}</p>
            </div>
            <div class="card-footer d-flex gap-2" style="background: var(--white-color);">
              <button class="btn btn-sm btn-outline-primary" @click="editAddress(addr)">
                <i class="fas fa-edit"></i> 编辑
              </button>
              <button class="btn btn-sm btn-outline-danger" @click="deleteAddress(addr.id)">
                <i class="fas fa-trash"></i> 删除
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <div class="modal" :class="{ show: showAddModal, 'd-block': showAddModal }" tabindex="-1">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">
              {{ editingId ? '编辑' : '添加' }}收货地址
            </h5>
            <button type="button" class="btn-close" @click="closeModal"></button>
          </div>
          <div class="modal-body">
            <form @submit.prevent="saveAddress">
              <div class="mb-3">
                <label class="form-label">省份 <span class="text-danger">*</span></label>
                <input 
                  type="text" 
                  class="form-control" 
                  v-model="form.province"
                  placeholder="请输入省份"
                  required
                />
              </div>
              <div class="mb-3">
                <label class="form-label">城市 <span class="text-danger">*</span></label>
                <input 
                  type="text" 
                  class="form-control" 
                  v-model="form.city"
                  placeholder="请输入城市"
                  required
                />
              </div>
              <div class="mb-3">
                <label class="form-label">区/县 <span class="text-danger">*</span></label>
                <input 
                  type="text" 
                  class="form-control" 
                  v-model="form.district"
                  placeholder="请输入区/县"
                  required
                />
              </div>
              <div class="mb-3">
                <label class="form-label">详细地址 <span class="text-danger">*</span></label>
                <textarea 
                  class="form-control" 
                  v-model="form.detailAddress"
                  placeholder="请输入详细地址"
                  rows="3"
                  required
                ></textarea>
              </div>
              <div class="d-flex justify-content-end gap-2">
                <button type="button" class="btn btn-secondary" @click="closeModal">取消</button>
                <button type="submit" class="btn btn-primary" :disabled="saving">
                  <i v-if="saving" class="fas fa-spinner fa-spin"></i>
                  <span v-else>保存</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
    
    <div v-if="showAddModal" class="modal-backdrop show"></div>
    
    <MallFooter />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import MallHeader from '@/components/MallHeader.vue'
import MallFooter from '@/components/MallFooter.vue'
import { getAddresses, createAddress, updateAddress, deleteAddress as deleteAddr } from '@/api/address'

const loading = ref(true)
const addresses = ref([])
const showAddModal = ref(false)
const editingId = ref(null)
const saving = ref(false)

const form = ref({
  province: '',
  city: '',
  district: '',
  detailAddress: ''
})

onMounted(fetchAddresses)

async function fetchAddresses() {
  loading.value = true
  try {
    const res = await getAddresses()
    addresses.value = res.data || []
  } catch (error) {
    console.error('加载收货地址失败:', error)
  } finally {
    loading.value = false
  }
}

function editAddress(addr) {
  editingId.value = addr.id
  form.value = {
    province: addr.province,
    city: addr.city,
    district: addr.district,
    detailAddress: addr.detailAddress
  }
  showAddModal.value = true
}

async function saveAddress() {
  saving.value = true
  try {
    if (editingId.value) {
      await updateAddress(editingId.value, form.value)
    } else {
      await createAddress(form.value)
    }
    closeModal()
    await fetchAddresses()
  } catch (error) {
    alert('保存失败：' + error.message)
  } finally {
    saving.value = false
  }
}

async function deleteAddress(id) {
  if (!confirm('确定要删除该收货地址吗？')) return
  
  try {
    await deleteAddr(id)
    await fetchAddresses()
  } catch (error) {
    alert('删除失败：' + error.message)
  }
}

function closeModal() {
  showAddModal.value = false
  editingId.value = null
  form.value = {
    province: '',
    city: '',
    district: '',
    detailAddress: ''
  }
}
</script>

<style scoped>
</style>
