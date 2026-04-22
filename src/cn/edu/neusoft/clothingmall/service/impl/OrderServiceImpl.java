package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.clothingmall.utils.StringUtils;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.clothingmall.dao.*;
import cn.edu.neusoft.clothingmall.dao.impl.*;
import cn.edu.neusoft.clothingmall.entity.*;
import cn.edu.neusoft.clothingmall.service.OrderService;

import java.util.Date;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

public class OrderServiceImpl implements OrderService {

    OrderDao orderDao = new OrderDaoImpl();
    OrderItemDao orderItemDao = new OrderItemDaoImpl();
    GoodsSkuDao goodsSkuDao = new GoodsSkuDaoImpl();
    GoodsDao goodsDao = new GoodsDaoImpl();
    GoodsSkuImgDao goodsSkuImgDao = new GoodsSkuImgDaoImpl();
    ShopDao shopDao = new ShopDaoImpl();
    CartDao cartDao = new CartDaoImpl();
    @Override
    public PageInfo<Order> getOrderListByUserId(String id, Integer page) {
        PageInfo<Order> orderPageInfo = orderDao.getOrderListByUserId(id, page);
        if (orderPageInfo.getList().size() > 0) {
            List<Order> newOrders = orderPageInfo.getList().stream().map(order -> {
                List<OrderItem> orderItemList = orderItemDao.getOrderItemList(order.getId());
                List<OrderItem> newOrderItems = orderItemList.stream().map(orderItem -> {
                    GoodsSku goodsSku = goodsSkuDao.selectGoodsSkuBySkuId(orderItem.getSkuId());
                    orderItem.setGoodsSku(goodsSku);
                    Goods goods = goodsDao.searchGoodsByGoodsId(goodsSku.getGoodsId());
                    orderItem.setGoods(goods);
                    return orderItem;
                }).collect(Collectors.toList());
                order.setOrderItemList(newOrderItems);
                return order;
            }).collect(Collectors.toList());
            orderPageInfo.setList(newOrders);
        }
        return orderPageInfo;
    }

    @Override
    public Order getOrder(String orderId) {
        Order order = orderDao.getOrderById(orderId);
        List<OrderItem> orderItemList = orderItemDao.getOrderItemList(orderId);
        if (orderItemList.size() > 0) {
            orderItemList.stream().map(orderItem -> {
                GoodsSku goodsSku = goodsSkuDao.selectGoodsSkuBySkuId(orderItem.getSkuId());
                List<GoodsSkuImg> goodsSkuImgList = goodsSkuImgDao.getGoodsSkuImgListBySkuId(orderItem.getSkuId());
                goodsSku.setGoodsSkuImgList(goodsSkuImgList);
                orderItem.setGoodsSku(goodsSku);
                Goods goods = goodsDao.searchGoodsByGoodsId(goodsSku.getGoodsId());
                orderItem.setGoods(goods);
                Shop shop = shopDao.getShopByShopId(goods.getBelongShopId());
                orderItem.setShop(shop);
                return orderItem;
            }).collect(Collectors.toList());
        }
        order.setOrderItemList(orderItemList);
        return order;
    }


    @Override
    public int updateOrder(String orderId) {
        return orderDao.updateOrder(orderId);
    }
    @Override
    public Order submitOrder(Order order, String[] cartItems, String skuId) {
        order.setId(UUID.randomUUID().toString());
        order.setCreateAt(new Date());
        order.setState(0);
        orderDao.insertOrder(order);
        if (cartItems != null) {
            for (String cartItemId : cartItems) {
                Cart cartItem = cartDao.selectCartById(cartItemId);
                if (cartItem != null) {
                    OrderItem orderItem = new OrderItem();
                    orderItem.setId(UUID.randomUUID().toString());
                    orderItem.setOrderId(order.getId());
                    orderItem.setCount(cartItem.getCount());
                    orderItem.setSkuId(cartItem.getSkuId());
                    orderItemDao.insertOrderItem(orderItem);
                }
                cartDao.deleteCartItemById(cartItemId);
            }
        }else if (StringUtils.hasText(skuId)){
            OrderItem  orderItem = new OrderItem();
            orderItem.setId(UUID.randomUUID().toString());
            orderItem.setCount(1);
            orderItem.setSkuId(skuId);
            orderItem.setOrderId(order.getId());
            orderItemDao.insertOrderItem(orderItem);
        }
        return order;
    }

    @Override
    public int cancelOrder(String orderId) {
        return orderDao.cancelOrder(orderId);
    }

}