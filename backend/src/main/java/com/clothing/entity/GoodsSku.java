package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.math.BigDecimal;
import java.util.List;

@Data
@Entity
@Table(name = "clothing_goods_sku")
public class GoodsSku {
    @Id
    private String id;
    
    @Column(name = "goods_id")
    private String goodsId;
    
    @Column(name = "sku_no")
    private String skuNo;
    
    @Column(name = "sku_uni_code")
    private String skuUniCode;
    
    private String remark;
    private Integer inventory;
    
    @Column(name = "original_price")
    private BigDecimal originalPrice;
    
    @Column(name = "current_price")
    private BigDecimal currentPrice;
    
    @Column(name = "box_size_length")
    private Integer boxSizeLength;
    
    @Column(name = "box_size_width")
    private Integer boxSizeWidth;
    
    @Column(name = "box_size_height")
    private Integer boxSizeHeight;
    
    @Column(name = "box_weight")
    private Integer boxWeight;
    
    @Transient
    private List<GoodsSkuImg> goodsSkuImgList;
}
