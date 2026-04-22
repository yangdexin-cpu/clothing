package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.entity.Cart;

public interface CartDao {
     PageInfo<Cart> getCartListByUserId(String id, Integer page) ;

     Cart getCartByUserIdAndSkuId(String skuId, String userId);

     int insertCart(Cart cart);

     int updateCart(Cart cart);

     int deleteCart(String id);

    Cart selectCartById(String cartItemId);
     void deleteCartItemById(String cartItemId);
}
