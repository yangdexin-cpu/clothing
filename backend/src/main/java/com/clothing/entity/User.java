package com.clothing.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "user")
public class User {
    @Id
    private String id;
    
    @Column(name = "create_at")
    private LocalDateTime createAt;
    
    private String number;
    
    @Column(name = "password_secret")
    private String passwordSecret;
    
    private String email;
    private String nickname;
    private String avatar;
    private String phone;
    
    @Column(name = "is_super_admin")
    private Boolean isSuperAdmin;
    
    private Integer sex;
    
    @Transient
    private String password;
    
    @Transient
    private String passwordConfirm;
}
