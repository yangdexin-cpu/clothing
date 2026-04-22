package cn.edu.neusoft.clothingmall.controller;

import cn.edu.neusoft.clothingmall.entity.Address;
import cn.edu.neusoft.clothingmall.entity.Cart;
import cn.edu.neusoft.clothingmall.service.AddressService;
import cn.edu.neusoft.clothingmall.service.CartService;
import cn.edu.neusoft.clothingmall.service.impl.AddressServiceImpl;
import cn.edu.neusoft.clothingmall.service.impl.CartServiceImpl;
import cn.edu.neusoft.clothingmall.utils.Constants;
import cn.edu.neusoft.clothingmall.utils.StringUtils;
import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestHeader;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.enums.RequestMethod;
import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.clothingmall.entity.Order;
import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.clothingmall.service.OrderService;
import cn.edu.neusoft.clothingmall.service.impl.OrderServiceImpl;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Controller
public class OrderController {
    OrderService orderService = new OrderServiceImpl();
    CartService cartService = new CartServiceImpl();
    AddressService addressService = new AddressServiceImpl();
    @RequestMapping("/myOrder")
    public ModelAndView order(HttpSession session , @RequestParam(name = "page" , defaultValue = "1") Integer page){
        ModelAndView modelAndView = new ModelAndView("order/order-list");
        User userInfo = (User)session.getAttribute("loginUser");
        if (userInfo == null){
            throw new ServiceException("请先登录，再查看我的订单");
        }
        PageInfo<Order> orderPageInfo = orderService.getOrderListByUserId(userInfo.getId(), page);
        modelAndView.addObject("orderList",orderPageInfo);
        return modelAndView;
    }
    @RequestMapping(value="/order-detail",methods= {RequestMethod.GET})
    public ModelAndView orderDetail(@RequestParam(name = "orderId") String orderId) {
        ModelAndView mv=new ModelAndView("order/order-detail");
        Order order = orderService.getOrder(orderId);
        mv.addObject("orderDetail",order);
        return mv;
    }
    @RequestMapping(value = "/order-pay")
    public ModelAndView orderPay(@RequestParam(name = "orderId") String orderId){
        ModelAndView mv = new ModelAndView("order/order-pay");
        Order order = orderService.getOrder(orderId);
        mv.addObject("orderDetail",order);
        return mv;
    }

    @RequestMapping(value = "/pay-order")
    public String payOrder(@RequestParam(name = "orderId") String orderId){
        orderService.updateOrder(orderId);
        return "redirect:./order-detail.action?orderId="+orderId;
    }

    @RequestMapping(value = "/order-confirm")
    public ModelAndView orderConfirm(@RequestParam(name = "cartItems") String[] cartItems,
                                     HttpSession session,
                                     Order order,@RequestParam(name="sku" )String skuId){
        ModelAndView modelAndView = new ModelAndView("order/order-confirm");
        modelAndView.addObject("skuId",skuId);
        List<Cart> cartList = new ArrayList<>();
        if (cartItems!=null){
            for (String cartItemId : cartItems){
                cartList.add(cartService.getCart(cartItemId));
            }
        }else if(StringUtils.hasText(skuId)){
            Cart cart = cartService.getCartBySkuId(skuId);
            cartList.add(cart);
        }
        modelAndView.addObject("cartItemList",cartList);


        //计算商品总数量和商品总价格
        BigDecimal totalPrice = new BigDecimal(0) ;
        Integer goodsCount = 0;
        for(int i = 0; i < cartList.size(); i++) {
            Cart cart = cartList.get(i);
            Integer count =cart.getCount();
            //计算商品总数量
            goodsCount = goodsCount +count;

            BigDecimal goodsPrice = cart.getGoodsSku().getCurrentPrice();
            goodsPrice = goodsPrice.multiply(new BigDecimal(count));
            //计算商品总价格
            totalPrice = totalPrice.add(goodsPrice);
        }


        User user = (User)session.getAttribute("loginUser");//获取用户信息
        order.setUserId(user.getId());//设置订单用户id
        List<Address> addressList = addressService.getAddressList(user.getId());//获取用户地址列表
        modelAndView.addObject("addressList", addressList);///设置用户地址列表

        modelAndView.addObject("cartItems", cartItems);
        modelAndView.addObject("goodsCount", goodsCount);
        modelAndView.addObject("totalPrice", totalPrice.doubleValue());
        return modelAndView;
    }

    @RequestMapping(value = {"/submit-order"}, methods = RequestMethod.POST)
    public ModelAndView submitOrder(Order order,
                                    @RequestParam(name = "cartItems") String[] cartItems,
                                    @RequestParam(name = "shippingAddress") String shippingAddressId,
                                    HttpSession session,
                                    @RequestParam(name = "skuId") String skuId) {
        if (order != null) {
            User user = (User)session.getAttribute("loginUser");
            order.setUserId(user.getId());
            Address address = addressService.getAddressById(shippingAddressId);
            if (address != null) {
                // 拼接完整的地址字符串
                String fullAddress = address.getProvince() + " " + address.getCity() + " " + address.getDistrict() + " " + address.getDetailAddress();
                // 设置 order 的 address 字段
                order.setAddress(fullAddress);
            }
            order = orderService.submitOrder(order,cartItems,skuId);
            ModelAndView mv = new ModelAndView("order/order-pay");
            mv.addObject("orderDetail", order);
            return mv;
        } else {
            return null;
        }
    }
    @RequestMapping("/cancel-order")
    public ModelAndView cancelOrder(@RequestParam(name = "orderId") String orderId) {
        // 设置视图为退款中提示页面
        ModelAndView modelAndView = new ModelAndView("order/order-canceling");
        modelAndView.addObject("orderId", orderId);
        return modelAndView;
    }
    @RequestMapping(value = "/order-cancel")
    public String orderCancel(@RequestParam(name = "orderId") String orderId){
        orderService.cancelOrder(orderId);
        return "redirect:./order-detail.action?orderId="+orderId;
    }

}