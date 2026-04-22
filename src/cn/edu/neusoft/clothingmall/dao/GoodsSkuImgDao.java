package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.GoodsSkuImg;

import java.util.List;

public interface GoodsSkuImgDao {
    List<GoodsSkuImg> getGoodsSkuImgListBySkuId(String skuId);
}
