package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.clothingmall.dao.GoodsSkuDao;
import cn.edu.neusoft.clothingmall.dao.impl.GoodsSkuDaoImpl;
import cn.edu.neusoft.clothingmall.entity.GoodsSku;
import cn.edu.neusoft.clothingmall.service.GoodsSkuService;

public class GoodsSkuServiceImpl implements GoodsSkuService {

    GoodsSkuDao goodsSkuDao = new GoodsSkuDaoImpl();
    @Override
    public GoodsSku selectGoodsSkuBySkuId(String skuId) {
        return goodsSkuDao.selectGoodsSkuBySkuId(skuId);
    }
}
