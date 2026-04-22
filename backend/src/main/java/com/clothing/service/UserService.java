package com.clothing.service;

import com.clothing.dto.LoginRequest;
import com.clothing.dto.LoginResponse;
import com.clothing.dto.RegisterRequest;
import com.clothing.entity.User;
import com.clothing.repository.UserRepository;
import com.clothing.security.JwtTokenProvider;
import com.clothing.util.MD5Util;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class UserService {
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private AuthenticationManager authenticationManager;
    
    @Autowired
    private JwtTokenProvider jwtTokenProvider;
    
    public LoginResponse login(LoginRequest request) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(request.getNumber(), request.getPassword())
        );
        
        SecurityContextHolder.getContext().setAuthentication(authentication);
        String token = jwtTokenProvider.generateToken(authentication);
        
        User user = userRepository.findByNumber(request.getNumber()).orElseThrow();
        
        return new LoginResponse(
                token,
                user.getNumber(),
                user.getNickname(),
                user.getAvatar(),
                user.getIsSuperAdmin()
        );
    }
    
    @Transactional
    public User register(RegisterRequest request) {
        if (userRepository.existsByNumber(request.getNumber())) {
            throw new RuntimeException("用户账号已经存在，请重新输入");
        }
        
        if (!request.getPassword().equals(request.getPasswordConfirm())) {
            throw new RuntimeException("两次输入的密码不一致");
        }
        
        User user = new User();
        user.setId(UUID.randomUUID().toString());
        user.setNumber(request.getNumber());
        user.setPasswordSecret(MD5Util.encrypt(request.getPassword()));
        user.setNickname(request.getNickname() != null ? request.getNickname() : request.getNumber());
        user.setEmail(request.getEmail());
        user.setPhone(request.getPhone());
        user.setIsSuperAdmin(false);
        user.setCreateAt(LocalDateTime.now());
        user.setSex(2);
        
        return userRepository.save(user);
    }
    
    public Optional<User> findByNumber(String number) {
        return userRepository.findByNumber(number);
    }
    
    public Optional<User> findById(String id) {
        return userRepository.findById(id);
    }
    
    public List<User> findAll() {
        return userRepository.findAll();
    }
    
    @Transactional
    public User update(User user) {
        return userRepository.save(user);
    }
    
    @Transactional
    public void deleteById(String id) {
        userRepository.deleteById(id);
    }
}
