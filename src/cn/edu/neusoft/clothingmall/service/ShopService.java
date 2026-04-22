package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.clothingmall.entity.Shop;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public interface ShopService {
    List<Shop> getShopList();
    Shop getShopByShopId(String shopId);
    PageInfo<Shop> getAllShops(Integer page);
    int insertShop(Shop shop);
    void deleteShop(String id);
    int updateShop(Shop shop); // 新增：更新店铺信息
    List<Shop> searchShops(String name); // 新增：按名称搜索
}
