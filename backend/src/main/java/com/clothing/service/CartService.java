package com.clothing.service;

import com.clothing.entity.Cart;
import com.clothing.entity.Goods;
import com.clothing.entity.GoodsSku;
import com.clothing.repository.CartRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class CartService {
    
    @Autowired
    private CartRepository cartRepository;
    
    @Autowired
    private GoodsService goodsService;
    
    public List<Cart> findByUserId(String userId) {
        List<Cart> cartList = cartRepository.findByUserId(userId);
        for (Cart cart : cartList) {
            GoodsSku sku = goodsService.findSkuById(cart.getSkuId());
            if (sku != null) {
                cart.setGoodsSku(sku);
                Optional<Goods> goodsOpt = goodsService.findById(sku.getGoodsId());
                goodsOpt.ifPresent(cart::setGoods);
            }
        }
        return cartList;
    }
    
    @Transactional
    public Cart addToCart(String userId, String skuId, Integer count) {
        Optional<Cart> existingCart = cartRepository.findByUserIdAndSkuId(userId, skuId);
        
        if (existingCart.isPresent()) {
            Cart cart = existingCart.get();
            cart.setCount(cart.getCount() + count);
            return cartRepository.save(cart);
        } else {
            Cart cart = new Cart();
            cart.setId(UUID.randomUUID().toString());
            cart.setUserId(userId);
            cart.setSkuId(skuId);
            cart.setCount(count);
            return cartRepository.save(cart);
        }
    }
    
    @Transactional
    public void updateCount(String cartId, Integer count) {
        Optional<Cart> cartOpt = cartRepository.findById(cartId);
        if (cartOpt.isPresent()) {
            Cart cart = cartOpt.get();
            cart.setCount(count);
            cartRepository.save(cart);
        }
    }
    
    @Transactional
    public void removeFromCart(String cartId) {
        cartRepository.deleteById(cartId);
    }
    
    @Transactional
    public void clearCart(String userId) {
        cartRepository.deleteByUserId(userId);
    }
}
