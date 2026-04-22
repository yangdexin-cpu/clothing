package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.clothingmall.dao.GoodsReviewDao;
import cn.edu.neusoft.clothingmall.entity.GoodsReview;
import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GoodsReviewDaoImpl implements GoodsReviewDao {

    private RowMapper<GoodsReview> rowMapper = new RowMapper<GoodsReview>() {
        @Override
        public GoodsReview mapRow(ResultSet rs, int rowNum) throws SQLException {
            GoodsReview review = new GoodsReview();
            review.setId(rs.getString("id"));
            review.setGoodsId(rs.getString("goods_id"));
            review.setUserId(rs.getString("user_id"));
            review.setRating(rs.getInt("rating"));
            review.setComment(rs.getString("comment"));
            review.setCreateAt(rs.getTimestamp("create_at"));
            return review;
        }
    };

    @Override
    public PageInfo<GoodsReview> getReviewsByGoodsId(String goodsId, Integer page) {
        String sql = "SELECT * FROM clothing_goods_review WHERE goods_id = ?";
        try {
            return JDBCTemplate.getPage(sql, rowMapper, new Object[]{goodsId}, page);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public int addReview(GoodsReview review) {
        String sql = "INSERT INTO clothing_goods_review(id, goods_id, user_id, rating, comment) VALUES (?, ?, ?, ?, ?)";
        return JDBCTemplate.update(sql, review.getId(), review.getGoodsId(), review.getUserId(), review.getRating(), review.getComment());
    }

    @Override
    public int deleteReviewById(String id) {
        String sql = "DELETE FROM clothing_goods_review WHERE id = ?";
        return JDBCTemplate.update(sql, id);
    }
}
