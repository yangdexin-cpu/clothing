package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.clothingmall.entity.GoodsReview;
import cn.edu.neusoft.framework.db.PageInfo;

public interface GoodsReviewService {
    /**
     * 获取商品的所有评价
     */
    PageInfo<GoodsReview> getReviewsByGoodsId(String goodsId, Integer page);

    /**
     * 添加新评价
     */
    int addReview(GoodsReview review);

    /**
     * 删除评价
     */
    int deleteReview(String id);
}
