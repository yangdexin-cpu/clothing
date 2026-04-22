package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.GoodsDescriptionDao;
import cn.edu.neusoft.clothingmall.entity.GoodsDescription;

import java.sql.ResultSet;
import java.sql.SQLException;

public class GoodsDescriptionDaoImpl implements GoodsDescriptionDao {
    private RowMapper<GoodsDescription> rowMapper=new RowMapper<GoodsDescription>(){

        @Override
        public GoodsDescription mapRow(ResultSet rs, int rowNum) throws SQLException {
            GoodsDescription row=new GoodsDescription();
            row.setId(rs.getString("id"));
            row.setGoodsId(rs.getString("goods_id"));
            row.setDescriptionContent(rs.getString("description_content"));
            row.setDescriptionData(rs.getString("description_data"));
            return row;
        }
    };
    @Override
    public GoodsDescription selectGoodsDescriptionByGoodsId(String id) {
        String sql = "select * from clothing_goods_description where goods_id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, id);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
     }
}
