package cn.edu.neusoft.clothingmall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.clothingmall.entity.*;
import cn.edu.neusoft.clothingmall.service.*;
import cn.edu.neusoft.clothingmall.service.impl.*;

import javax.servlet.http.HttpServletRequest;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import java.util.UUID;
@Controller
public class ShopController {
    ShopService shopService = new ShopServiceImpl();
    @RequestMapping("/shop/list")//店铺管理
    public ModelAndView shopManagement(HttpServletRequest request) {
        List<Shop> shopList = shopService.getShopList(); // 假设已实现 getShopList()
        request.setAttribute("shopList", shopList);
        return new ModelAndView("shop/shop-management");
    }

    @RequestMapping("/shop/detail")//店铺详情
    public ModelAndView shopDetail(@RequestParam(name = "id") String id, HttpServletRequest request) {
        Shop shop = shopService.getShopByShopId(id); // 需要实现 getShopByShopId
        request.setAttribute("shop", shop);
        return new ModelAndView("shop/shop-detail");
    }


    @RequestMapping("/shop/edit")//修改店铺
    public ModelAndView shopEdit(@RequestParam(name = "id") String id, HttpServletRequest request) {
        Shop shop = shopService.getShopByShopId(id);
        request.setAttribute("shop", shop);
        return new ModelAndView("shop/shop-edit");
    }

    @RequestMapping("/shop/update")//修改店铺完成
    public String shopUpdate(Shop shop) {
        shopService.updateShop(shop);
        return "redirect:./list.action";
    }
    @RequestMapping("/shop/delete")//删除店铺
    public String shopDelete(@RequestParam(name = "id") String id) {
        shopService.deleteShop(id); // 需要实现 deleteShop
        return "redirect:./list.action";
    }

    @RequestMapping("/shop/search")//搜索
    public ModelAndView shopSearch(@RequestParam(name = "name") String name,
                                   HttpServletRequest request){
        List<Shop> shopList = shopService.searchShops(name);
        request.setAttribute("shopList", shopList);
        return new ModelAndView("shop/shop-management");
    }
    @RequestMapping("/add-shop")//添加店铺
    public ModelAndView addShopPage() {
        return new ModelAndView("shop/add-shop"); // 添加店铺页面
    }

    @RequestMapping("/add-shop-complete")//添加店铺完成
    public String addShopComplete(Shop shop) {
        shop.setId(UUID.randomUUID().toString());
        shop.setCreateAt(new Date());
        shopService.insertShop(shop);
        return "redirect:./shop/list.action";
    }
}