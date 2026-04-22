package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.GoodsTypeDao;
import cn.edu.neusoft.clothingmall.entity.GoodsType;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GoodsTypeDaoImpl implements GoodsTypeDao {
    RowMapper<GoodsType> rowMapper=new RowMapper<GoodsType>() {

        @Override
        public GoodsType mapRow(ResultSet rs, int rowNum) throws SQLException {
            GoodsType row=new GoodsType();
            row.setId(rs.getString("id"));
            row.setCreateAt(rs.getDate("create_at"));
            row.setBelongGroupId(rs.getString("belong_group_id"));
            row.setName(rs.getString("name"));
            row.setDescription(rs.getString("description"));
            row.setImage(rs.getString("image"));
            row.setSort(rs.getInt("sort"));
            return row;
        }

    };
    @Override
    public List<GoodsType> selectGoodsTypeListByGroupId(String id) {
        String sql = "select * from clothing_goods_type where belong_group_id=?";
        return JDBCTemplate.query(sql, rowMapper, id);
    }
}
