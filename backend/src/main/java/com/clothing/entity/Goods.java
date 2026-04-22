package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

@Data
@Entity
@Table(name = "clothing_goods")
public class Goods {
    @Id
    private String id;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    @Column(name = "belong_shop_id")
    private String belongShopId;
    
    @Column(name = "goods_no")
    private String goodsNo;
    
    private String name;
    
    @Column(name = "production_place")
    private String productionPlace;
    
    @Column(name = "type_id")
    private String typeId;
    
    @Transient
    private Shop belongShop;
    
    @Transient
    private List<GoodsSku> goodsSkuList;
}
