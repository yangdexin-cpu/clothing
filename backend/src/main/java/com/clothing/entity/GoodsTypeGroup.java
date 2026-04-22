package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "clothing_goods_type_group")
public class GoodsTypeGroup {
    @Id
    private String id;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    @Column(name = "belong_shop_id")
    private String belongShopId;
    
    private String name;
    private String description;
    private Integer sort;
}
