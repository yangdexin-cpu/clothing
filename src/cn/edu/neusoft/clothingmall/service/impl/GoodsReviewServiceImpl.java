package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.clothingmall.dao.impl.GoodsReviewDaoImpl;
import cn.edu.neusoft.clothingmall.entity.GoodsReview;
import cn.edu.neusoft.clothingmall.service.GoodsReviewService;
import cn.edu.neusoft.framework.db.PageInfo;

public class GoodsReviewServiceImpl implements GoodsReviewService {

    private final GoodsReviewDaoImpl goodsReviewDao = new GoodsReviewDaoImpl();

    @Override
    public PageInfo<GoodsReview> getReviewsByGoodsId(String goodsId, Integer page) {
       return goodsReviewDao.getReviewsByGoodsId(goodsId, page);
    }

    @Override
    public int addReview(GoodsReview review) {
        return goodsReviewDao.addReview(review);
    }

    @Override
    public int deleteReview(String id) {
        return goodsReviewDao.deleteReviewById(id);
    }
}
