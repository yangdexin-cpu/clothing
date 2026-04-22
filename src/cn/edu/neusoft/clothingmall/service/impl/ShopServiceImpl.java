package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.clothingmall.dao.ShopDao;
import cn.edu.neusoft.clothingmall.dao.impl.ShopDaoImpl;
import cn.edu.neusoft.clothingmall.entity.Shop;
import cn.edu.neusoft.clothingmall.service.ShopService;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public class ShopServiceImpl implements ShopService {

    ShopDao shopDao = new ShopDaoImpl();

    @Override
    public List<Shop> getShopList() {
        return shopDao.getShopList();
    }

    @Override
    public Shop getShopByShopId(String shopId) {
        return shopDao.getShopByShopId(shopId);
    }
    @Override
    public PageInfo<Shop> getAllShops(Integer page) {
        return shopDao.getAllShops(page);
    }

    @Override
    public int insertShop(Shop shop) {
        return shopDao.insertShop(shop);
    }

    @Override
    public void deleteShop(String id) {
        shopDao.deleteShop(id);
    }
    @Override
    public int updateShop(Shop shop) {
        return shopDao.updateShop(shop);
    }

    @Override
    public List<Shop> searchShops(String name) {
        return shopDao.searchShops(name);
    }

}
