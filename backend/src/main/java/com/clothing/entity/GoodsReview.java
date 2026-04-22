package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "clothing_goods_review")
public class GoodsReview {
    @Id
    private String id;
    
    @Column(name = "goods_id")
    private String goodsId;
    
    @Column(name = "user_id")
    private String userId;
    
    private Integer rating;
    private String comment;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    @Transient
    private User user;
}
