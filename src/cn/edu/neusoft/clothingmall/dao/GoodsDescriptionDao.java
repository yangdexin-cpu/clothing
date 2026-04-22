package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.GoodsDescription;

public interface GoodsDescriptionDao {
    GoodsDescription selectGoodsDescriptionByGoodsId(String id);
}
