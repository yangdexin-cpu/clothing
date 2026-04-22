package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "clothing_order_item")
public class OrderItem {
    @Id
    private String id;
    
    @Column(name = "order_id")
    private String orderId;
    
    @Column(name = "goods_id")
    private String goodsId;
    
    @Column(name = "sku_id")
    private String skuId;
    
    @Column(name = "goods_name")
    private String goodsName;
    
    @Column(name = "sku_remark")
    private String skuRemark;
    
    @Column(name = "sku_image")
    private String skuImage;
    
    @Column(name = "current_price")
    private Double currentPrice;
    
    private Integer count;
    
    @Transient
    private Goods goods;
    
    @Transient
    private GoodsSku goodsSku;
}
