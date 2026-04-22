package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.clothingmall.entity.GoodsTypeGroup;

import java.util.List;

public interface GoodsTypeGroupService {
    List<GoodsTypeGroup> selectGoodsTypeGroupsByShopId(String shopId);
}
