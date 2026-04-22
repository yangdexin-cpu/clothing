package com.clothing.controller;

import com.clothing.common.Result;
import com.clothing.entity.Shop;
import com.clothing.service.ShopService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/shops")
@CrossOrigin(origins = "http://localhost:5173")
public class ShopController {
    
    @Autowired
    private ShopService shopService;
    
    @GetMapping("/hot")
    public Result<List<Shop>> getHotShops() {
        List<Shop> shops = shopService.findHotShops();
        return Result.success(shops);
    }
    
    @GetMapping("/{id}")
    public Result<Shop> getShopById(@PathVariable String id) {
        Optional<Shop> shop = shopService.findById(id);
        return shop.map(Result::success).orElseGet(() -> Result.error("店铺不存在"));
    }
    
    @GetMapping
    public Result<List<Shop>> getAllShops() {
        List<Shop> shops = shopService.findAllActiveShops();
        return Result.success(shops);
    }
}
