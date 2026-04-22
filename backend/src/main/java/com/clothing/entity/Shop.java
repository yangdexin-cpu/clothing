package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "clothing_shop")
public class Shop {
    @Id
    private String id;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    private String name;
    private String description;
    
    @Column(name = "business_time")
    private String businessTime;
    
    private String phone;
    private String theme;
    
    @Column(name = "owner_user")
    private String ownerUser;
    
    private String logo;
    
    @Column(name = "is_self_support")
    private Boolean isSelfSupport;
    
    @Column(name = "check_state")
    private Integer checkState;
    
    @Column(name = "business_state")
    private Integer businessState;
}
