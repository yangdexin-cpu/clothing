package com.clothing.controller;

import com.clothing.common.Result;
import com.clothing.entity.User;
import com.clothing.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/users")
@CrossOrigin(origins = "http://localhost:5173")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    @GetMapping
    public Result<List<User>> getAllUsers() {
        List<User> users = userService.findAll();
        return Result.success(users);
    }
    
    @GetMapping("/{id}")
    public Result<User> getUserById(@PathVariable String id) {
        return userService.findById(id)
                .map(Result::success)
                .orElseGet(() -> Result.error("用户不存在"));
    }
    
    @PostMapping
    public Result<User> createUser(@RequestBody User user) {
        return Result.success(userService.update(user));
    }
    
    @PutMapping("/{id}")
    public Result<User> updateUser(@PathVariable String id, @RequestBody User user) {
        user.setId(id);
        return Result.success(userService.update(user));
    }
    
    @DeleteMapping("/{id}")
    public Result<Void> deleteUser(@PathVariable String id) {
        userService.deleteById(id);
        return Result.success();
    }
}
