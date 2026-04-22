package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.GoodsDao;
import cn.edu.neusoft.clothingmall.entity.Goods;
import com.mysql.cj.util.StringUtils;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class GoodsDaoImpl implements GoodsDao {
    private RowMapper<Goods> rowMapper=new RowMapper<Goods>() {
        @Override
        public Goods mapRow(ResultSet rs, int rowNum) throws SQLException {
            Goods row=new Goods();
            row.setId(rs.getString("id"));
            row.setCreateAt(rs.getDate("create_at"));
            row.setBelongShopId(rs.getString("belong_shop_id"));
            row.setGoodsNo(rs.getString("goods_no"));
            row.setName(rs.getString("name"));
            row.setProductionPlace(rs.getString("production_place"));
            return row;
        }
    };

    @Override
    public PageInfo<Goods> searchGoodsByName(String keyword, Integer page) {
        String keywordLike = "%" + keyword + "%";
        String sql = "select * from clothing_goods where name like ?";
        try {
            return JDBCTemplate.getPage(sql,rowMapper,new Object[]{keywordLike},page);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public List<Goods> listLatestGoods() {
        String sql = "select * from clothing_goods order by create_at desc limit 6";
        return JDBCTemplate.query(sql, rowMapper, null);
    }
    @Override
    public List<Goods> listLatestGoods1() {
        String sql = "select * from clothing_goods order by create_at desc ";
        return JDBCTemplate.query(sql, rowMapper, null);
    }
    @Override
    public PageInfo<Goods> selectGoodsListByShopId(String shopId, String typeId, Integer page) {
        if(StringUtils.isNullOrEmpty(typeId)){
            String sql = "select * from clothing_goods where belong_shop_id=?";
            try {
                return JDBCTemplate.getPage(sql,rowMapper,new Object[]{shopId},page);
            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        }else {
            String sql = "select * from clothing_goods where belong_shop_id=? and type_id=?";
            try {
                return JDBCTemplate.getPage(sql,rowMapper,new Object[]{shopId,typeId},page);
            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        }

    }@Override
    public Goods searchGoodsByGoodsId(String id) {
        String sql = "select * from clothing_goods where id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, new Object[]{id});
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
