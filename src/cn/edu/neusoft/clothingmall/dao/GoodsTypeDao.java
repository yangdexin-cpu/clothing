package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.GoodsType;

import java.util.List;

public interface GoodsTypeDao {
    List<GoodsType> selectGoodsTypeListByGroupId(String id);
}
