package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "address")
public class Address {
    @Id
    private String id;
    
    @Column(name = "user_id")
    private String userId;
    
    private String province;
    private String city;
    private String district;
    
    @Column(name = "detail_address")
    private String detailAddress;
}
