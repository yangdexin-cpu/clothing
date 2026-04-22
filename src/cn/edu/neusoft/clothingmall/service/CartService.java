package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.entity.Cart;

public interface CartService {
    PageInfo<Cart> getCartListByUserId(String id, Integer page);

    int addCart(String skuId ,String userId);

    int deleteCart(String id);

    int updateCart(String cartItemId, Integer count);

    Cart getCart(String cartItemId);

    Cart getCartBySkuId(String skuId);
}
