<template>
  <div>
    <AdminHeader />
    
    <div class="admin-body">
      <router-view />
    </div>
  </div>
</template>

<script setup>
import AdminHeader from '@/components/AdminHeader.vue'
</script>

<style scoped>
</style>
