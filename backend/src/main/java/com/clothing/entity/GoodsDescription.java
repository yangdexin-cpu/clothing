package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "clothing_goods_description")
public class GoodsDescription {
    @Id
    private String id;
    
    @Column(name = "goods_id")
    private String goodsId;
    
    @Column(name = "description_content")
    private String descriptionContent;
    
    @Column(name = "description_data")
    private String descriptionData;
}
