package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.entity.Order;

public interface OrderService {
    PageInfo<Order> getOrderListByUserId(String id, Integer page);

    Order getOrder(String orderId);

    int updateOrder(String orderId);

    Order submitOrder(Order order, String[] cartItems ,String skuId);
    int cancelOrder(String orderId);
}

