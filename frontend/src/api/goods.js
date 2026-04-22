import request from './axios'

export const getNewGoods = () => {
  return request.get('/goods/new')
}

export const getGoodsById = (id) => {
  return request.get(`/goods/${id}`)
}

export const getGoodsByShop = (shopId) => {
  return request.get(`/goods/shop/${shopId}`)
}

export const getAllGoods = () => {
  return request.get('/goods')
}

export const searchGoods = (keyword) => {
  return request.get(`/search?keyword=${encodeURIComponent(keyword)}`)
}
