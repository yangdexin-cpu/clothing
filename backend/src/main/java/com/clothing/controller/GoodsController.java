package com.clothing.controller;

import com.clothing.common.Result;
import com.clothing.entity.Goods;
import com.clothing.service.GoodsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/goods")
@CrossOrigin(origins = "http://localhost:5173")
public class GoodsController {
    
    @Autowired
    private GoodsService goodsService;
    
    @GetMapping("/new")
    public Result<List<Goods>> getNewGoods() {
        List<Goods> goods = goodsService.findNewGoods();
        return Result.success(goods);
    }
    
    @GetMapping("/{id}")
    public Result<Goods> getGoodsById(@PathVariable String id) {
        Optional<Goods> goods = goodsService.findById(id);
        return goods.map(Result::success).orElseGet(() -> Result.error("商品不存在"));
    }
    
    @GetMapping("/shop/{shopId}")
    public Result<List<Goods>> getGoodsByShop(@PathVariable String shopId) {
        List<Goods> goods = goodsService.findByShopId(shopId);
        return Result.success(goods);
    }
    
    @GetMapping
    public Result<List<Goods>> getAllGoods() {
        List<Goods> goods = goodsService.findAll();
        return Result.success(goods);
    }
}
