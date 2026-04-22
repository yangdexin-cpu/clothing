package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.dao.AddressDao;
import cn.edu.neusoft.clothingmall.dao.impl.AddressDaoImpl;
import cn.edu.neusoft.clothingmall.entity.Address;
import cn.edu.neusoft.clothingmall.service.AddressService;

import java.util.List;
import java.util.UUID;

public class AddressServiceImpl implements AddressService {
    AddressDao addressDao = new AddressDaoImpl();
    @Override
    public PageInfo<Address> selectAddressPageListByUserId(String userId, Integer page) {
        return addressDao.selectAddressPageListByUserId(userId, page);
    }

    @Override
    public int insertAddress(Address address) {
        address.setId(UUID.randomUUID().toString());
        return addressDao.insertAddress(address);
    }

    @Override
    public int updateAddress(Address address) {
        return addressDao.updateAddress(address);
    }

    @Override
    public int deleteAddress(String addressId) {
        return addressDao.deleteAddress(addressId);
    }
    @Override
    public List<Address> getAddressList(String id) {
        return addressDao.getAddressList(id);
    }

    @Override
    public Address getAddressById(String shippingAddressId) {
        return addressDao.getAddressById(shippingAddressId);
    }
}
