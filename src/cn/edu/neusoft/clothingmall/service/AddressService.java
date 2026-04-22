package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.entity.Address;

import java.util.List;

public interface AddressService {
    PageInfo<Address> selectAddressPageListByUserId(String userId, Integer page);

    int insertAddress(Address address);

    int updateAddress(Address address);

    int deleteAddress(String addressId);

    List<Address> getAddressList(String id);

    Address getAddressById(String shippingAddressId);
}
