package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.clothingmall.entity.Goods;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public interface GoodsService {
    List<Goods> listLatestGoods();
    List<Goods> listLatestGoods1();
    PageInfo<Goods> searchGoods(String keyword,Integer page, String sort);

    PageInfo<Goods> selectGoodsListByShopId(String shopId , String typeId, Integer page);
    Goods searchGoodsByGoodsId(String id);
}
