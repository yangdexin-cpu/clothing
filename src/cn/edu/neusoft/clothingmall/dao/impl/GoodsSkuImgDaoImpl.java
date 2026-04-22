package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.GoodsSkuImgDao;
import cn.edu.neusoft.clothingmall.entity.GoodsSkuImg;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GoodsSkuImgDaoImpl implements GoodsSkuImgDao {
    private RowMapper<GoodsSkuImg> rowMapper=new RowMapper<GoodsSkuImg>() {

        @Override
        public GoodsSkuImg mapRow(ResultSet rs, int rowNum) throws SQLException {
            GoodsSkuImg row=new GoodsSkuImg();
            row.setId(rs.getString("id"));
            row.setCreateAt(rs.getDate("create_at"));
            row.setBelongGoodsId(rs.getString("belong_goods_id"));
            row.setSkuId(rs.getString("sku_id"));
            row.setImage(rs.getString("image"));
            return row;
        }
    };
    @Override
    public List<GoodsSkuImg> getGoodsSkuImgListBySkuId(String skuId) {
        String sql = "select * from clothing_goods_sku_img where sku_id=?";
        return JDBCTemplate.query(sql,rowMapper,skuId);
    }
}
