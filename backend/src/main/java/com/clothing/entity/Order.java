package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

@Data
@Entity
@Table(name = "clothing_order")
public class Order {
    @Id
    private String id;
    
    @Column(name = "order_no")
    private String orderNo;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    @Column(name = "user_id")
    private String userId;
    
    @Column(name = "address_id")
    private String addressId;
    
    @Column(name = "total_amount")
    private Double totalAmount;
    
    @Column(name = "total_count")
    private Integer totalCount;
    
    @Column(name = "order_state")
    private Integer orderState;
    
    @Transient
    private List<OrderItem> orderItems;
    
    @Transient
    private Address address;
}
