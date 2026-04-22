package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.CartDao;
import cn.edu.neusoft.clothingmall.entity.Cart;

import java.sql.ResultSet;
import java.sql.SQLException;

public class CartDaoImpl implements CartDao {
    private RowMapper<Cart> rowMapper = new RowMapper<Cart>() {
        @Override
        public Cart mapRow(ResultSet rs, int rowNum) throws SQLException {
            Cart row = new Cart();
            row.setId(rs.getString("id"));
            row.setUserId(rs.getString("user_id"));
            row.setSkuId(rs.getString("sku_id"));
            row.setCount(rs.getInt("count"));
            return row;
        }
    };
    @Override
    public PageInfo<Cart> getCartListByUserId(String id, Integer page) {
        String sql = "select * from cart where user_id = ?";
        try {
            return JDBCTemplate.getPage(sql, rowMapper, new Object[]{id}, page);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public Cart getCartByUserIdAndSkuId(String skuId, String userId) {
        String sql = "select * from cart where sku_id=? and user_id=?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, skuId, userId);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public int insertCart(Cart cart) {
        String sql = "insert into cart(id,user_id,sku_id,count) values (?,?,?,?)";
        return JDBCTemplate.update(sql, cart.getId(), cart.getUserId(), cart.getSkuId(), cart.getCount());
    }

    @Override
    public int updateCart(Cart cart) {
        String sql = "update cart set count=? where id=?";
        return JDBCTemplate.update(sql, cart.getCount(), cart.getId());
    }
    @Override
    public int deleteCart(String id) {
        String sql = "delete from cart where id = ?";
        return JDBCTemplate.update(sql, id);
    }
    @Override
    public Cart selectCartById(String cartItemId) {
        String sql="SELECT id,user_id,sku_id,count FROM cart WHERE id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, new Object[]{cartItemId});
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public void deleteCartItemById(String cartItemId) {
        String sql="delete from cart where id=?";
        JDBCTemplate.update(sql,cartItemId);
    }
}
