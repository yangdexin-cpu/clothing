package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "clothing_goods_type")
public class GoodsType {
    @Id
    private String id;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    @Column(name = "belong_group_id")
    private String belongGroupId;
    
    private String name;
    private String description;
    private String image;
    private Integer sort;
}
