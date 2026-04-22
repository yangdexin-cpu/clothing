package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.OrderDao;
import cn.edu.neusoft.clothingmall.entity.Order;

import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderDaoImpl implements OrderDao {
    private RowMapper<Order> rowMapper = new RowMapper<Order>() {
        @Override
        public Order mapRow(ResultSet rs, int rowNum) throws SQLException {
            Order row = new Order();
            row.setId(rs.getString("id"));
            row.setCreateAt(rs.getDate("create_at"));
            row.setTotalPrice(rs.getBigDecimal("total_price").doubleValue());
            row.setUserId(rs.getString("user_id"));
            row.setTotalCount(rs.getInt("total_count"));
            row.setState(rs.getInt("state"));
            row.setAddress(rs.getString("address"));
            return row;
        }
    };

    @Override
    public PageInfo<Order> getOrderListByUserId(String id, Integer page) {
        String sql = "select * from `order` where user_id=? order by create_at desc";
        try {
            return JDBCTemplate.getPage(sql, rowMapper, new Object[]{id}, page);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public Order getOrderById(String orderId) {
        String sql = "select * from `order` where id=?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, orderId);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public int updateOrder(String orderId) {
        String sql = "update `order` set state = 20 where id = ?";
        return JDBCTemplate.update(sql, orderId);
    }
    @Override
    public void insertOrder(Order order) {
        String sql="INSERT INTO `order` ( id, create_at, user_id, total_price, total_count, state, address ) VALUES ( ?, ?, ?, ?, ?, ?, ? )";
        JDBCTemplate.update(sql, order.getId(),order.getCreateAt()
                ,order.getUserId(),order.getTotalPrice(),order.getTotalCount(),order.getState(),order.getAddress());
    }
    @Override
    public int cancelOrder(String orderId) {
        String sql = "UPDATE `order` SET state = 0 WHERE id = ?";
        return JDBCTemplate.update(sql, orderId);
    }

}