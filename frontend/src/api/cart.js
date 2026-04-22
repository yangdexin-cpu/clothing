import request from './axios'

export const getCart = () => {
  return request.get('/cart')
}

export const addToCart = (data) => {
  return request.post('/cart/add', data)
}

export const updateCartItem = (cartId, count) => {
  return request.put(`/cart/${cartId}`, { count })
}

export const removeFromCart = (cartId) => {
  return request.delete(`/cart/${cartId}`)
}
