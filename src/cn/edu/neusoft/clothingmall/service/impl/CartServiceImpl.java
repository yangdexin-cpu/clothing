package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.dao.CartDao;
import cn.edu.neusoft.clothingmall.dao.GoodsDao;
import cn.edu.neusoft.clothingmall.dao.GoodsSkuDao;
import cn.edu.neusoft.clothingmall.dao.GoodsSkuImgDao;
import cn.edu.neusoft.clothingmall.dao.impl.CartDaoImpl;
import cn.edu.neusoft.clothingmall.dao.impl.GoodsDaoImpl;
import cn.edu.neusoft.clothingmall.dao.impl.GoodsSkuDaoImpl;
import cn.edu.neusoft.clothingmall.dao.impl.GoodsSkuImgDaoImpl;
import cn.edu.neusoft.clothingmall.entity.Cart;
import cn.edu.neusoft.clothingmall.entity.Goods;
import cn.edu.neusoft.clothingmall.entity.GoodsSku;
import cn.edu.neusoft.clothingmall.entity.GoodsSkuImg;
import cn.edu.neusoft.clothingmall.service.CartService;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

public class CartServiceImpl implements CartService {
    CartDao cartDao = new CartDaoImpl();
    GoodsSkuDao goodsSkuDao = new GoodsSkuDaoImpl();
    GoodsSkuImgDao goodsSkuImgDao = new GoodsSkuImgDaoImpl();
    GoodsDao goodsDao = new GoodsDaoImpl();
    @Override
    public PageInfo<Cart> getCartListByUserId(String id, Integer page) {
        PageInfo<Cart> cartPageInfo = cartDao.getCartListByUserId(id,page);
        if(cartPageInfo.getList().size()>0){
            List<Cart> cartList = cartPageInfo.getList().stream().map(cart -> {
                GoodsSku goodsSku =  goodsSkuDao.selectGoodsSkuBySkuId(cart.getSkuId());
                List<GoodsSkuImg> goodsSkuImgList =goodsSkuImgDao.getGoodsSkuImgListBySkuId(cart.getSkuId());
                goodsSku.setGoodsSkuImgList(goodsSkuImgList);
                cart.setGoodsSku(goodsSku);
                Goods goods = goodsDao.searchGoodsByGoodsId(goodsSku.getGoodsId());
                cart.setGoods(goods);
                return cart;
            }).collect(Collectors.toList());
            cartPageInfo.setList(cartList);
        }
        return cartPageInfo;
    }

    @Override
    public int addCart(String skuId, String userId) {
        Cart exitCart = cartDao.getCartByUserIdAndSkuId(skuId, userId);
        Cart cart= new Cart();
        if(exitCart == null){
            cart.setId(UUID.randomUUID().toString());
            cart.setSkuId(skuId);
            cart.setUserId(userId);
            cart.setCount(1);
            return cartDao.insertCart(cart);
        }else {
            cart.setCount(exitCart.getCount()+1);
            cart.setId(exitCart.getId());
            return cartDao.updateCart(cart);
        }
    }
    @Override
    public int deleteCart(String id) {
        return cartDao.deleteCart(id);
    }
    @Override
    public int updateCart(String cartItemId, Integer count) {
        Cart cart = new Cart();
        cart.setId(cartItemId);
        cart.setCount(count);
        return cartDao.updateCart(cart);
    }
    @Override
    public Cart getCart(String cartItemId) {
        Cart cart = cartDao.selectCartById(cartItemId);
        GoodsSku goodsSku = goodsSkuDao.selectGoodsSkuBySkuId(cart.getSkuId());
        List<GoodsSkuImg> goodsSkuImgList = goodsSkuImgDao.getGoodsSkuImgListBySkuId(cart.getSkuId());
        goodsSku.setGoodsSkuImgList(goodsSkuImgList);
        cart.setGoodsSku(goodsSku);
        if(cart.getGoodsSku() != null){
            cart.setGoods(goodsDao.searchGoodsByGoodsId(cart.getGoodsSku().getGoodsId()));
        }
        return cart;
    }

    @Override
    public Cart getCartBySkuId(String skuId) {
        Cart cart = new Cart();
        cart.setCount(1);
        GoodsSku goodsSku = goodsSkuDao.selectGoodsSkuBySkuId(skuId);
        List<GoodsSkuImg> goodsSkuImgList = goodsSkuImgDao.getGoodsSkuImgListBySkuId(skuId);
        goodsSku.setGoodsSkuImgList(goodsSkuImgList);
        cart.setGoodsSku(goodsSku);
        cart.setSkuId(skuId);
        Goods goods = goodsDao.searchGoodsByGoodsId(goodsSku.getGoodsId());
        cart.setGoods(goods);
        return cart;
    }
}
