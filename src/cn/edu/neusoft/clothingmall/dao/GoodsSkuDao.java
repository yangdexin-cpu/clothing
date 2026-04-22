package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.GoodsSku;

import java.util.List;

public interface GoodsSkuDao {
    List<GoodsSku> getGoodsSkuListByGoodsId(String goodsId);

    GoodsSku selectGoodsSkuBySkuId(String skuId);
}
