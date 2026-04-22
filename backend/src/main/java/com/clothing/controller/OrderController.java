package com.clothing.controller;

import com.clothing.common.Result;
import com.clothing.entity.Order;
import com.clothing.entity.OrderItem;
import com.clothing.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/api/orders")
@CrossOrigin(origins = "http://localhost:5173")
public class OrderController {
    
    @Autowired
    private OrderService orderService;
    
    @GetMapping
    public Result<List<Order>> getOrders(@AuthenticationPrincipal UserDetails userDetails) {
        if (userDetails == null) {
            return Result.error("请先登录");
        }
        List<Order> orders = orderService.findByUserId(userDetails.getUsername());
        return Result.success(orders);
    }
    
    @GetMapping("/{id}")
    public Result<Order> getOrderById(@PathVariable String id) {
        Optional<Order> order = orderService.findById(id);
        return order.map(Result::success).orElseGet(() -> Result.error("订单不存在"));
    }
    
    @PostMapping
    public Result<Order> createOrder(@AuthenticationPrincipal UserDetails userDetails,
                                      @RequestBody Map<String, Object> request) {
        if (userDetails == null) {
            return Result.error("请先登录");
        }
        
        Order order = new Order();
        order.setUserId(userDetails.getUsername());
        order.setAddressId((String) request.get("addressId"));
        order.setTotalAmount(((Number) request.get("totalAmount")).doubleValue());
        order.setTotalCount((Integer) request.get("totalCount"));
        
        @SuppressWarnings("unchecked")
        List<OrderItem> items = (List<OrderItem>) request.get("items");
        
        Order saved = orderService.createOrder(order, items);
        return Result.success(saved);
    }
    
    @PutMapping("/{id}/state")
    public Result<Order> updateOrderState(@PathVariable String id,
                                           @RequestBody Map<String, Integer> request) {
        Integer state = request.get("state");
        Order order = orderService.updateOrderState(id, state);
        return order != null ? Result.success(order) : Result.error("订单不存在");
    }
}
