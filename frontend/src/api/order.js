import request from './axios'

export const getOrders = () => {
  return request.get('/orders')
}

export const getOrderById = (id) => {
  return request.get(`/orders/${id}`)
}

export const createOrder = (data) => {
  return request.post('/orders', data)
}

export const updateOrderState = (id, state) => {
  return request.put(`/orders/${id}/state`, { state })
}
