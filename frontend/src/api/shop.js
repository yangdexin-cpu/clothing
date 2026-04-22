import request from './axios'

export const getHotShops = () => {
  return request.get('/shops/hot')
}

export const getShopById = (id) => {
  return request.get(`/shops/${id}`)
}

export const getAllShops = () => {
  return request.get('/shops')
}
