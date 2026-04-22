package com.clothing.service;

import com.clothing.entity.Goods;
import com.clothing.entity.GoodsSku;
import com.clothing.entity.GoodsSkuImg;
import com.clothing.entity.Shop;
import com.clothing.repository.GoodsRepository;
import com.clothing.repository.GoodsSkuImgRepository;
import com.clothing.repository.GoodsSkuRepository;
import com.clothing.repository.ShopRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class GoodsService {
    
    @Autowired
    private GoodsRepository goodsRepository;
    
    @Autowired
    private GoodsSkuRepository goodsSkuRepository;
    
    @Autowired
    private GoodsSkuImgRepository goodsSkuImgRepository;
    
    @Autowired
    private ShopRepository shopRepository;
    
    public List<Goods> findNewGoods() {
        List<Goods> goodsList = goodsRepository.findTop6ByOrderByCreateAtDesc();
        return enrichGoodsWithDetails(goodsList);
    }
    
    public List<Goods> search(String keyword) {
        List<Goods> goodsList = goodsRepository.searchByKeyword(keyword);
        return enrichGoodsWithDetails(goodsList);
    }
    
    public Optional<Goods> findById(String id) {
        Optional<Goods> goodsOpt = goodsRepository.findById(id);
        if (goodsOpt.isPresent()) {
            Goods goods = goodsOpt.get();
            enrichGoodsWithDetails(goods);
            return Optional.of(goods);
        }
        return Optional.empty();
    }
    
    public List<Goods> findByShopId(String shopId) {
        List<Goods> goodsList = goodsRepository.findByBelongShopId(shopId);
        return enrichGoodsWithDetails(goodsList);
    }
    
    public List<Goods> findAll() {
        List<Goods> goodsList = goodsRepository.findAll();
        return enrichGoodsWithDetails(goodsList);
    }
    
    private List<Goods> enrichGoodsWithDetails(List<Goods> goodsList) {
        for (Goods goods : goodsList) {
            enrichGoodsWithDetails(goods);
        }
        return goodsList;
    }
    
    private void enrichGoodsWithDetails(Goods goods) {
        List<GoodsSku> skuList = goodsSkuRepository.findByGoodsId(goods.getId());
        for (GoodsSku sku : skuList) {
            List<GoodsSkuImg> imgList = goodsSkuImgRepository.findBySkuId(sku.getId());
            sku.setGoodsSkuImgList(imgList);
        }
        goods.setGoodsSkuList(skuList);
        
        if (goods.getBelongShopId() != null) {
            Optional<Shop> shopOpt = shopRepository.findById(goods.getBelongShopId());
            shopOpt.ifPresent(goods::setBelongShop);
        }
    }
    
    public GoodsSku findSkuById(String skuId) {
        return goodsSkuRepository.findById(skuId).orElse(null);
    }
    
    public Goods save(Goods goods) {
        return goodsRepository.save(goods);
    }
    
    public void deleteById(String id) {
        goodsRepository.deleteById(id);
    }
}
