package com.clothing.dto;

import lombok.Data;

@Data
public class LoginRequest {
    private String number;
    private String password;
}
