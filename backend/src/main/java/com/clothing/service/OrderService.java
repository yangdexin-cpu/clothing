package com.clothing.service;

import com.clothing.entity.Order;
import com.clothing.entity.OrderItem;
import com.clothing.repository.OrderItemRepository;
import com.clothing.repository.OrderRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class OrderService {
    
    @Autowired
    private OrderRepository orderRepository;
    
    @Autowired
    private OrderItemRepository orderItemRepository;
    
    @Autowired
    private GoodsService goodsService;
    
    public List<Order> findByUserId(String userId) {
        List<Order> orders = orderRepository.findByUserIdOrderByCreateAtDesc(userId);
        for (Order order : orders) {
            enrichOrderWithDetails(order);
        }
        return orders;
    }
    
    public Optional<Order> findById(String id) {
        Optional<Order> orderOpt = orderRepository.findById(id);
        if (orderOpt.isPresent()) {
            enrichOrderWithDetails(orderOpt.get());
        }
        return orderOpt;
    }
    
    private void enrichOrderWithDetails(Order order) {
        List<OrderItem> items = orderItemRepository.findByOrderId(order.getId());
        for (OrderItem item : items) {
            if (item.getSkuId() != null) {
                item.setGoodsSku(goodsService.findSkuById(item.getSkuId()));
            }
        }
        order.setOrderItems(items);
    }
    
    @Transactional
    public Order createOrder(Order order, List<OrderItem> orderItems) {
        String orderId = UUID.randomUUID().toString();
        order.setId(orderId);
        order.setOrderNo(generateOrderNo());
        order.setCreateAt(LocalDateTime.now());
        order.setOrderState(10);
        
        Order savedOrder = orderRepository.save(order);
        
        for (OrderItem item : orderItems) {
            item.setId(UUID.randomUUID().toString());
            item.setOrderId(orderId);
            orderItemRepository.save(item);
        }
        
        return savedOrder;
    }
    
    private String generateOrderNo() {
        return "ORD" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss")) 
                + String.format("%04d", (int)(Math.random() * 10000));
    }
    
    @Transactional
    public Order updateOrderState(String orderId, Integer state) {
        Optional<Order> orderOpt = orderRepository.findById(orderId);
        if (orderOpt.isPresent()) {
            Order order = orderOpt.get();
            order.setOrderState(state);
            return orderRepository.save(order);
        }
        return null;
    }
}
