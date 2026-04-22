package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "clothing_goods_sku_img")
public class GoodsSkuImg {
    @Id
    private String id;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    @Column(name = "belong_goods_id")
    private String belongGoodsId;
    
    @Column(name = "sku_id")
    private String skuId;
    
    private String image;
}
