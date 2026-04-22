<template>
  <div class="admin-section">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h3 class="admin-section-title mb-0" style="border: none; padding: 0; margin: 0;">
        <i class="fas fa-users" style="color: var(--theme-color-primary);"></i>
        用户管理
      </h3>
      <button class="btn btn-primary btn-sm" @click="showAddModal = true">
        <i class="fas fa-plus"></i> 添加用户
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
            <th>用户账号</th>
            <th>昵称</th>
            <th>邮箱</th>
            <th>手机号</th>
            <th>角色</th>
            <th>创建时间</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="user in users" :key="user.id">
            <td>{{ user.number }}</td>
            <td>{{ user.nickname }}</td>
            <td>{{ user.email || '-' }}</td>
            <td>{{ user.phone || '-' }}</td>
            <td>
              <span :class="['badge', user.isSuperAdmin ? 'badge-warning' : 'badge-info']">
                {{ user.isSuperAdmin ? '管理员' : '普通用户' }}
              </span>
            </td>
            <td>{{ user.createAt || '-' }}</td>
            <td>
              <div class="action-btns">
                <button class="btn btn-sm btn-outline-primary" @click="editUser(user)">
                  <i class="fas fa-edit"></i> 编辑
                </button>
                <button class="btn btn-sm btn-outline-danger" @click="deleteUser(user.id)">
                  <i class="fas fa-trash"></i> 删除
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    
    <div class="modal" :class="{ show: showAddModal, 'd-block': showAddModal }" tabindex="-1">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">
              {{ editingId ? '编辑' : '添加' }}用户
            </h5>
            <button type="button" class="btn-close" @click="closeModal"></button>
          </div>
          <div class="modal-body">
            <form @submit.prevent="saveUser">
              <div class="mb-3">
                <label class="form-label">用户账号 <span class="text-danger">*</span></label>
                <input 
                  type="text" 
                  class="form-control" 
                  v-model="form.number"
                  placeholder="请输入用户账号"
                  :disabled="!!editingId"
                  required
                />
              </div>
              <div class="mb-3">
                <label class="form-label">昵称</label>
                <input 
                  type="text" 
                  class="form-control" 
                  v-model="form.nickname"
                  placeholder="请输入昵称"
                />
              </div>
              <div class="mb-3">
                <label class="form-label">邮箱</label>
                <input 
                  type="email" 
                  class="form-control" 
                  v-model="form.email"
                  placeholder="请输入邮箱"
                />
              </div>
              <div class="mb-3">
                <label class="form-label">手机号</label>
                <input 
                  type="tel" 
                  class="form-control" 
                  v-model="form.phone"
                  placeholder="请输入手机号"
                />
              </div>
              <div v-if="!editingId" class="mb-3">
                <label class="form-label">密码 <span class="text-danger">*</span></label>
                <input 
                  type="password" 
                  class="form-control" 
                  v-model="form.password"
                  placeholder="请输入密码"
                  required
                />
              </div>
              <div class="mb-3">
                <div class="form-check">
                  <input 
                    type="checkbox" 
                    class="form-check-input" 
                    v-model="form.isSuperAdmin"
                    id="isAdmin"
                  />
                  <label class="form-check-label" for="isAdmin">
                    设为管理员
                  </label>
                </div>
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
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const loading = ref(true)
const users = ref([])
const showAddModal = ref(false)
const editingId = ref(null)
const saving = ref(false)

const form = ref({
  number: '',
  nickname: '',
  email: '',
  phone: '',
  password: '',
  isSuperAdmin: false
})

onMounted(() => {
  users.value = [
    {
      id: '1',
      number: 'yangdexin',
      nickname: '杨得欣',
      email: 'yangdexin@example.com',
      phone: '17551663496',
      isSuperAdmin: true,
      createAt: '2023-01-01 10:00:00'
    },
    {
      id: '2',
      number: '021',
      nickname: '测试用户',
      email: 'test@example.com',
      phone: '18887277822',
      isSuperAdmin: false,
      createAt: '2023-02-15 14:30:00'
    }
  ]
  loading.value = false
})

const editUser = (user) => {
  editingId.value = user.id
  form.value = {
    number: user.number,
    nickname: user.nickname || '',
    email: user.email || '',
    phone: user.phone || '',
    password: '',
    isSuperAdmin: user.isSuperAdmin || false
  }
  showAddModal.value = true
}

const saveUser = async () => {
  saving.value = true
  
  try {
    await new Promise(resolve => setTimeout(resolve, 500))
    
    if (editingId.value) {
      const index = users.value.findIndex(u => u.id === editingId.value)
      if (index > -1) {
        users.value[index] = {
          ...users.value[index],
          ...form.value
        }
      }
    } else {
      users.value.push({
        id: Date.now().toString(),
        ...form.value,
        createAt: new Date().toLocaleString()
      })
    }
    
    closeModal()
  } catch (error) {
    alert('保存失败：' + error.message)
  } finally {
    saving.value = false
  }
}

const deleteUser = (id) => {
  if (!confirm('确定要删除该用户吗？')) return
  
  const index = users.value.findIndex(u => u.id === id)
  if (index > -1) {
    users.value.splice(index, 1)
  }
}

const closeModal = () => {
  showAddModal.value = false
  editingId.value = null
  form.value = {
    number: '',
    nickname: '',
    email: '',
    phone: '',
    password: '',
    isSuperAdmin: false
  }
}
</script>

<style scoped>
</style>
