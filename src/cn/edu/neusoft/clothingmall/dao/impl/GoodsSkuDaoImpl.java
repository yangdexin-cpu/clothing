package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.GoodsSkuDao;
import cn.edu.neusoft.clothingmall.entity.GoodsSku;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GoodsSkuDaoImpl implements GoodsSkuDao {
    private RowMapper<GoodsSku> rowMapper=new RowMapper<GoodsSku>() {
        @Override
        public GoodsSku mapRow(ResultSet rs, int rowNum) throws SQLException {
            GoodsSku row=new GoodsSku();
            row.setId(rs.getString("id"));
            row.setGoodsId(rs.getString("goods_id"));
            row.setSkuNo(rs.getString("sku_no"));
            row.setSkuUniCode(rs.getString("sku_uni_code"));
            row.setRemark(rs.getString("remark"));
            row.setInventory(rs.getInt("inventory"));
            row.setOriginalPrice(rs.getBigDecimal("original_price"));
            row.setCurrentPrice(rs.getBigDecimal("current_price"));
            row.setBoxSizeLength(rs.getInt("box_size_length"));
            row.setBoxSizeWidth(rs.getInt("box_size_width"));
            row.setBoxSizeHeight(rs.getInt("box_size_height"));
            row.setBoxWeight(rs.getInt("box_weight"));
            return row;
        }
    };
    @Override
    public List<GoodsSku> getGoodsSkuListByGoodsId(String goodsId) {
        String sql = "select * from clothing_goods_sku where goods_id=?";
        return JDBCTemplate.query(sql,rowMapper,goodsId);
    }
    @Override
    public GoodsSku selectGoodsSkuBySkuId(String skuId) {
        String sql = "select * from clothing_goods_sku where id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, skuId);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
