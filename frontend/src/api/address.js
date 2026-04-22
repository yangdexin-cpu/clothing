import request from './axios'

export const getAddresses = () => {
  return request.get('/address')
}

export const createAddress = (data) => {
  return request.post('/address', data)
}

export const updateAddress = (id, data) => {
  return request.put(`/address/${id}`, data)
}

export const deleteAddress = (id) => {
  return request.delete(`/address/${id}`)
}
