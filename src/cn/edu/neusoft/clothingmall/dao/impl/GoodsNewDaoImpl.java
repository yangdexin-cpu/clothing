package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.clothingmall.dao.GoodsNewDao;
import cn.edu.neusoft.clothingmall.entity.GoodsNew;
import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GoodsNewDaoImpl implements GoodsNewDao {

    private RowMapper<GoodsNew> rowMapper = new RowMapper<GoodsNew>() {
        @Override
        public GoodsNew mapRow(ResultSet rs, int rowNum) throws SQLException {
            GoodsNew goods = new GoodsNew();
            goods.setId(rs.getInt("id"));
            goods.setName(rs.getString("name"));
            goods.setGoodsNo(rs.getString("goods_no"));
            goods.setGoodsType(rs.getString("goods_type"));
            goods.setProductionPlace(rs.getString("production_place"));
            goods.setRemark(rs.getString("remark"));
            goods.setPrice(rs.getString("price"));
            return goods;
        }
    };

    @Override
    public List<GoodsNew> getGoodsList() {
        String sql = "SELECT * FROM goods ORDER BY id ASC";
        return JDBCTemplate.query(sql, rowMapper, null);
    }

    @Override
    public GoodsNew getGoodsById(Integer id) {
        String sql = "SELECT * FROM goods WHERE id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, id);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public PageInfo<GoodsNew> getAllGoods(Integer page) {
        String sql = "SELECT * FROM goods";
        try {
            return JDBCTemplate.getPage(sql, rowMapper, page);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public int insertGoods(GoodsNew goods) {
        String sql = "INSERT INTO goods(name, goods_no, goods_type, production_place, remark, price) VALUES (?, ?, ?, ?, ?, ?)";
        return JDBCTemplate.update(sql,
                goods.getName(),
                goods.getGoodsNo(),
                goods.getGoodsType(),
                goods.getProductionPlace(),
                goods.getRemark(),
                goods.getPrice());
    }

    @Override
    public void deleteGoods(Integer id) {
        String sql = "DELETE FROM goods WHERE id = ?";
        JDBCTemplate.update(sql, id);
    }

    @Override
    public int updateGoods(GoodsNew goods) {
        String sql = "UPDATE goods SET name=?, goods_no=?, goods_type=?, production_place=?, remark=?, price=? WHERE id=?";
        return JDBCTemplate.update(sql,
                goods.getName(),
                goods.getGoodsNo(),
                goods.getGoodsType(),
                goods.getProductionPlace(),
                goods.getRemark(),
                goods.getPrice(),
                goods.getId());
    }

    @Override
    public List<GoodsNew> searchGoods(String name) {
        String sql = "SELECT * FROM goods WHERE name LIKE ?";
        return JDBCTemplate.query(sql, rowMapper, "%" + name + "%");
    }
}
