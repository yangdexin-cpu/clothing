package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.entity.Order;

public interface OrderDao {
    PageInfo<Order> getOrderListByUserId(String id, Integer page);

    Order getOrderById(String orderId);

    int updateOrder(String orderId);


    void insertOrder(Order order);
    int cancelOrder(String orderId);
}
