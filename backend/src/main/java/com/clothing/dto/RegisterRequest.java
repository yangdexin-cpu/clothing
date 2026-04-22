package com.clothing.dto;

import lombok.Data;

@Data
public class RegisterRequest {
    private String number;
    private String password;
    private String passwordConfirm;
    private String nickname;
    private String email;
    private String phone;
}
