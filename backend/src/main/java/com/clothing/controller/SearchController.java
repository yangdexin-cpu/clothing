package com.clothing.controller;

import com.clothing.common.Result;
import com.clothing.entity.Goods;
import com.clothing.service.GoodsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/search")
@CrossOrigin(origins = "http://localhost:5173")
public class SearchController {
    
    @Autowired
    private GoodsService goodsService;
    
    @GetMapping
    public Result<List<Goods>> search(@RequestParam String keyword) {
        List<Goods> goods = goodsService.search(keyword);
        return Result.success(goods);
    }
}
