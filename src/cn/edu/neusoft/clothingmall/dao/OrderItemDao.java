package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.OrderItem;

import java.util.List;

public interface OrderItemDao {
    List<OrderItem> getOrderItemList(String id);
    void insertOrderItem(OrderItem orderItem);
}
