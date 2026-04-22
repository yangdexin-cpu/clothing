package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.OrderItemDao;
import cn.edu.neusoft.clothingmall.entity.OrderItem;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class OrderItemDaoImpl implements OrderItemDao {
    private RowMapper<OrderItem> rowMapper = new RowMapper<OrderItem>() {
        @Override
        public OrderItem mapRow(ResultSet rs, int rowNum) throws SQLException {
            OrderItem row = new OrderItem();
            row.setId(rs.getString("id"));
            row.setOrderId(rs.getString("order_id"));
            row.setSkuId(rs.getString("sku_id"));
            row.setCount(rs.getInt("count"));
            return row;
        }
    };
    @Override
    public List<OrderItem> getOrderItemList(String id) {
        String sql = "select * from order_item where order_id=?";
        return JDBCTemplate.query(sql,rowMapper,id);
    }
    @Override
    public void insertOrderItem(OrderItem orderItem) {
        String sql="INSERT INTO order_item ( id, order_id, sku_id, count ) VALUES ( ?, ?, ?, ? )";
        JDBCTemplate.update(sql, orderItem.getId(),orderItem.getOrderId()
                ,orderItem.getSkuId(),orderItem.getCount());
    }

}
