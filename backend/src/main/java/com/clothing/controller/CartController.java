package com.clothing.controller;

import com.clothing.common.Result;
import com.clothing.entity.Cart;
import com.clothing.service.CartService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/cart")
@CrossOrigin(origins = "http://localhost:5173")
public class CartController {
    
    @Autowired
    private CartService cartService;
    
    @GetMapping
    public Result<List<Cart>> getCart(@AuthenticationPrincipal UserDetails userDetails) {
        if (userDetails == null) {
            return Result.error("请先登录");
        }
        List<Cart> cart = cartService.findByUserId(userDetails.getUsername());
        return Result.success(cart);
    }
    
    @PostMapping("/add")
    public Result<Cart> addToCart(@AuthenticationPrincipal UserDetails userDetails,
                                   @RequestBody Map<String, Object> request) {
        if (userDetails == null) {
            return Result.error("请先登录");
        }
        String skuId = (String) request.get("skuId");
        Integer count = (Integer) request.getOrDefault("count", 1);
        Cart cart = cartService.addToCart(userDetails.getUsername(), skuId, count);
        return Result.success(cart);
    }
    
    @PutMapping("/{cartId}")
    public Result<Void> updateCount(@PathVariable String cartId,
                                     @RequestBody Map<String, Integer> request) {
        Integer count = request.get("count");
        cartService.updateCount(cartId, count);
        return Result.success();
    }
    
    @DeleteMapping("/{cartId}")
    public Result<Void> removeFromCart(@PathVariable String cartId) {
        cartService.removeFromCart(cartId);
        return Result.success();
    }
}
