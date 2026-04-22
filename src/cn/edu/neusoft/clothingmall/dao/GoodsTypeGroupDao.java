package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.GoodsTypeGroup;

import java.util.List;

public interface GoodsTypeGroupDao {

    List<GoodsTypeGroup> selectGoodsTypeGroupsByShopId(String shopId);
}
