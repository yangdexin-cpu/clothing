package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.GoodsReview;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public interface GoodsReviewDao {
    /**
     * 根据商品ID分页查询评价列表
     */
    PageInfo<GoodsReview> getReviewsByGoodsId(String goodsId, Integer page);

    /**
     * 添加新的评价
     */
    int addReview(GoodsReview review);

    /**
     * 根据评价ID删除评价
     */
    int deleteReviewById(String id);
}
