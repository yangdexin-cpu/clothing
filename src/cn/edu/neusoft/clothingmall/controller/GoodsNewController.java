package cn.edu.neusoft.clothingmall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.clothingmall.entity.GoodsNew;
import cn.edu.neusoft.clothingmall.service.GoodsNewService;
import cn.edu.neusoft.clothingmall.service.impl.GoodsNewServiceImpl;

import javax.servlet.http.HttpServletRequest;
import java.util.List;

@Controller
public class GoodsNewController {

    private GoodsNewService goodsNewService = new GoodsNewServiceImpl();

    /**
     * 商品列表页面
     */
    @RequestMapping("/goodsnew/list")
    public ModelAndView goodsNewList(HttpServletRequest request) {
        List<GoodsNew> goodsNewList = goodsNewService.getGoodsList();
        request.setAttribute("goodsNewList", goodsNewList);
        return new ModelAndView("goodsnew/goodsnew-list");
    }

    /**
     * 商品详情页面
     */
    @RequestMapping("/goodsnew/detail")
    public ModelAndView goodsNewDetail(@RequestParam(name = "id") Integer id, HttpServletRequest request) {
        GoodsNew goodsNew = goodsNewService.getGoodsById(id);
        request.setAttribute("goodsNew", goodsNew);
        return new ModelAndView("goodsnew/goodsnew-detail");
    }

    /**
     * 编辑商品页面
     */
    @RequestMapping("/goodsnew/edit")
    public ModelAndView goodsNewEdit(@RequestParam(name = "id") Integer id, HttpServletRequest request) {
        GoodsNew goodsNew = goodsNewService.getGoodsById(id);
        request.setAttribute("goodsNew", goodsNew);
        return new ModelAndView("goodsnew/goodsnew-edit");
    }

    /**
     * 更新商品信息
     */
    @RequestMapping("/goodsnew/update")
    public String goodsNewUpdate(GoodsNew goodsNew) {
        goodsNewService.updateGoods(goodsNew);
        return "redirect:./list.action";
    }

    /**
     * 删除商品
     */
    @RequestMapping("/goodsnew/delete")
    public String goodsNewDelete(@RequestParam(name = "id") Integer id) {
        goodsNewService.deleteGoods(id);
        return "redirect:./list.action";
    }

    /**
     * 搜索商品（按名称）
     */
    @RequestMapping("/goodsnew/search")
    public ModelAndView goodsNewSearch(@RequestParam(name = "name") String name,
                                       HttpServletRequest request) {
        List<GoodsNew> goodsNewList = goodsNewService.searchGoods(name);
        request.setAttribute("goodsNewList", goodsNewList);
        return new ModelAndView("goodsnew/goodsnew-list");
    }

    /**
     * 跳转到添加商品页面
     */
    @RequestMapping("/add-goodsnew")
    public ModelAndView addGoodsNewPage() {
        return new ModelAndView("goodsnew/add-goodsnew");
    }

    /**
     * 完成添加商品
     */
    @RequestMapping("/add-goodsnew-complete")
    public String addGoodsNewComplete(GoodsNew goodsNew) {
        goodsNewService.insertGoods(goodsNew);
        return "redirect:./goodsnew/list.action";
    }
}
