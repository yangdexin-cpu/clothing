package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.GoodsTypeGroupDao;
import cn.edu.neusoft.clothingmall.entity.GoodsTypeGroup;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GoodsTypeGroupDaoImpl implements GoodsTypeGroupDao {
    private RowMapper<GoodsTypeGroup> rowMapper=new RowMapper<GoodsTypeGroup>() {
        @Override
        public GoodsTypeGroup mapRow(ResultSet rs, int rowNum) throws SQLException {
            GoodsTypeGroup row=new GoodsTypeGroup();
            row.setId(rs.getString("id"));
            row.setCreateAt(rs.getDate("create_at"));
            row.setBelongShopId(rs.getString("belong_shop_id"));
            row.setName(rs.getString("name"));
            row.setDescription(rs.getString("description"));
            row.setSort(rs.getInt("sort"));
            return row;
        }

    };
    @Override
    public List<GoodsTypeGroup> selectGoodsTypeGroupsByShopId(String shopId ) {
        String  sql = "select * from clothing_goods_type_group where belong_shop_id=?";
        return JDBCTemplate.query(sql,rowMapper,shopId);
    }

}
