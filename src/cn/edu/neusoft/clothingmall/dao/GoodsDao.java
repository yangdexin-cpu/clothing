package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.Goods;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public interface GoodsDao {
    PageInfo<Goods> searchGoodsByName(String keyword ,Integer page) ;



    List<Goods> listLatestGoods();
    List<Goods> listLatestGoods1();

    PageInfo<Goods> selectGoodsListByShopId(String shopId, String typeId, Integer page);

    Goods searchGoodsByGoodsId(String id);
}
