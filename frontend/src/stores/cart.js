import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { getCart, addToCart, updateCartItem, removeFromCart } from '@/api/cart'

export const useCartStore = defineStore('cart', () => {
  const cartItems = ref([])
  
  const totalCount = computed(() => {
    return cartItems.value.reduce((sum, item) => sum + (item.count || 0), 0)
  })
  
  const totalAmount = computed(() => {
    return cartItems.value.reduce((sum, item) => {
      const price = item.goodsSku?.currentPrice || 0
      return sum + price * (item.count || 0)
    }, 0)
  })
  
  const fetchCart = async () => {
    try {
      const res = await getCart()
      cartItems.value = res.data || []
    } catch (error) {
      console.error('获取购物车失败:', error)
    }
  }
  
  const addItem = async (skuId, count = 1) => {
    await addToCart({ skuId, count })
    await fetchCart()
  }
  
  const updateCount = async (cartId, count) => {
    await updateCartItem(cartId, count)
    await fetchCart()
  }
  
  const removeItem = async (cartId) => {
    await removeFromCart(cartId)
    await fetchCart()
  }
  
  const clearCart = () => {
    cartItems.value = []
  }
  
  return {
    cartItems,
    totalCount,
    totalAmount,
    fetchCart,
    addItem,
    updateCount,
    removeItem,
    clearCart
  }
})
