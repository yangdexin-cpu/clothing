package cn.edu.neusoft.clothingmall.controller;
import cn.edu.neusoft.clothingmall.entity.*;
import cn.edu.neusoft.clothingmall.service.*;
import cn.edu.neusoft.clothingmall.service.impl.*;
import cn.edu.neusoft.clothingmall.utils.StringUtils;
import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.model.ModelAndView;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Controller
public class ClothingMallController {

    ShopService shopService = new ShopServiceImpl();
    GoodsService goodsService = new GoodsServiceImpl();
    GoodsTypeGroupService goodsTypeGroupService = new GoodsTypeGroupServiceImpl();
    GoodsSkuService goodsSkuService = new GoodsSkuServiceImpl();
    @RequestMapping("/index")
    public ModelAndView testIndex(){
        ModelAndView modelAndView = new ModelAndView("clothingmall/index");
        List<Shop> shops = shopService.getShopList();
        modelAndView.addObject("shopList",shops);
        List<Goods> goodsList = goodsService.listLatestGoods();
        modelAndView.addObject("goodsList",goodsList);
        return  modelAndView;
    }
    @RequestMapping("/search")
    public ModelAndView search(@RequestParam(name = "keyword") String keyword,
                               @RequestParam(name = "page", defaultValue = "1") Integer page,
                               @RequestParam(name = "sort") String sort) {
        ModelAndView modelAndView = new ModelAndView("clothingmall/search");
        PageInfo<Goods> goodsList = goodsService.searchGoods(keyword, page, sort);
        modelAndView.addObject("goodsList", goodsList);
        modelAndView.addObject("keyword", keyword);
        return modelAndView;
    }
    @RequestMapping("/showShop")
    public ModelAndView showShop(@RequestParam(name = "id")String shopId,
                                 @RequestParam(name = "typeId")String typeId,
                                 @RequestParam(name = "page", defaultValue = "1")Integer page)  {
        ModelAndView modelAndView = new ModelAndView("clothingmall/shop");
        List<GoodsTypeGroup> goodsTypeGroups = goodsTypeGroupService.selectGoodsTypeGroupsByShopId(shopId);
        modelAndView.addObject("goodsTypeGroupList",goodsTypeGroups);
        Shop shop = shopService.getShopByShopId(shopId);
        modelAndView.addObject("shop",shop);
        PageInfo<Goods> goodsList = goodsService.selectGoodsListByShopId(shopId,typeId,page);
        modelAndView.addObject("goodsList",goodsList);
        modelAndView.addObject("selectedType",typeId);
        return modelAndView;
    }
    @RequestMapping("/goods-detail")
    public ModelAndView showGoodsDetail(@RequestParam(name = "id" ) String id,
                                        @RequestParam(name = "sku", defaultValue = "") String skuId,
                                        @RequestParam(name = "page", defaultValue = "1") Integer page,
                                        HttpSession session) {
        ModelAndView modelAndView = new ModelAndView("clothingmall/goods-detail");
        Goods goods = goodsService.searchGoodsByGoodsId(id);
        modelAndView.addObject("goods", goods);

        GoodsSku selectedGoodsSku = StringUtils.hasText(skuId)
                ? goodsSkuService.selectGoodsSkuBySkuId(skuId)
                : goods.getGoodsSkuList().get(0);
        modelAndView.addObject("selectedGoodsSku", selectedGoodsSku);

        List<String> imageList = new ArrayList<>();
        if (StringUtils.isEmpty(skuId)) {
            goods.getGoodsSkuList().get(0).getGoodsSkuImgList().forEach(goodsSkuImg -> {
                imageList.add(goodsSkuImg.getImage());
            });
        } else {
            goods.getGoodsSkuList().forEach(goodsSku -> {
                if (skuId.equals(goodsSku.getId())) {
                    goodsSku.getGoodsSkuImgList().forEach(goodsSkuImg -> {
                        imageList.add(goodsSkuImg.getImage());
                    });
                }
            });
        }
        modelAndView.addObject("images", imageList);

        GoodsReviewService goodsReviewService = new GoodsReviewServiceImpl();
        PageInfo<GoodsReview> reviews = goodsReviewService.getReviewsByGoodsId(id, page);
        modelAndView.addObject("reviews", reviews); // 关键：将评论加入视图模型

        // 新增浏览记录逻辑（保持原方法不变）
        List<Goods> viewedGoodsList = (List<Goods>) session.getAttribute("viewedGoodsList");
        if (viewedGoodsList == null) {
            viewedGoodsList = new ArrayList<>();
        }

        // 避免重复添加
        boolean exists = viewedGoodsList.stream().anyMatch(g -> g.getId().equals(goods.getId()));
        if (!exists) {
            viewedGoodsList.add(0, goods); // 插入到最前面
            if (viewedGoodsList.size() > 5) { // 最多保留5个
                viewedGoodsList.remove(viewedGoodsList.size() - 1);
            }
            session.setAttribute("viewedGoodsList", viewedGoodsList);
        }

        return modelAndView;
    }
    @RequestMapping("/showAllShops")
    public ModelAndView showAllShops(@RequestParam(name = "page", defaultValue = "1") Integer page) {
        ModelAndView modelAndView = new ModelAndView("clothingmall/shop-list");
        List<Shop> shops = shopService.getShopList(); // 获取所有店铺
        modelAndView.addObject("shopList", shops);
        return modelAndView;
    }

    @RequestMapping("/showAllGoods")
    public ModelAndView showAllGoods() {
        ModelAndView modelAndView = new ModelAndView("clothingmall/goods-list");
        List<Goods> goodsList = goodsService.listLatestGoods1(); // 获取所有商品
        modelAndView.addObject("goodsList", goodsList);
        return modelAndView;
    }
    @RequestMapping("/submit-review")
    public String submitReview(@RequestParam(name ="goodsId") String goodsId,
                                     @RequestParam(name ="rating") int rating,
                                     @RequestParam(name ="comment") String comment,
                               @RequestParam(name = "page", defaultValue = "1") Integer page,
                                     HttpSession session) {
        User userInfo = (User) session.getAttribute("loginUser");
        GoodsReviewService goodsReviewService = new GoodsReviewServiceImpl();
        GoodsReview review = new GoodsReview();
        review.setId(UUID.randomUUID().toString()); // 生成唯一ID
        review.setGoodsId(goodsId);
        review.setUserId(userInfo.getId());
        review.setRating(rating);
        review.setComment(comment);
        goodsReviewService.addReview(review);
        goodsReviewService.getReviewsByGoodsId(goodsId,page);
        return "redirect:./goods-detail.action?id=" + goodsId;
    }
    @RequestMapping("/delete-review")
    public String deleteReview(@RequestParam(name = "id") String reviewId,
                               @RequestParam(name = "goodsId") String goodsId) {
        GoodsReviewService goodsReviewService = new GoodsReviewServiceImpl();
        goodsReviewService.deleteReview(reviewId);
        return "redirect:./goods-detail.action?id=" + goodsId;
    }

}
