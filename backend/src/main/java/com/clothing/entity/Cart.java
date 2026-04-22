package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "cart")
public class Cart {
    @Id
    private String id;
    
    @Column(name = "user_id")
    private String userId;
    
    @Column(name = "sku_id")
    private String skuId;
    
    private Integer count;
    
    @Transient
    private Goods goods;
    
    @Transient
    private GoodsSku goodsSku;
}
