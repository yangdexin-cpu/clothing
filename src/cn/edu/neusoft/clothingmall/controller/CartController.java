package cn.edu.neusoft.clothingmall.controller;
import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.clothingmall.entity.Cart;
import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.clothingmall.service.CartService;
import cn.edu.neusoft.clothingmall.service.impl.CartServiceImpl;
import javax.servlet.http.HttpSession;
@Controller
public class CartController {
    CartService cartService = new CartServiceImpl();
    @RequestMapping("/myCart")
    public ModelAndView getCartList(@RequestParam(name = "page" , defaultValue = "1")Integer page, HttpSession session){
        ModelAndView modelAndView = new ModelAndView("clothingmall/cart-list");
        User userInfo = (User) session.getAttribute("loginUser");
        if (userInfo == null){
            throw  new ServiceException("请先登录，再看购物车");
        }
        PageInfo<Cart> cartPageInfo = cartService.getCartListByUserId(userInfo.getId(),page);
        modelAndView.addObject("cartPageInfo",cartPageInfo);
        return modelAndView;
    }

    @RequestMapping("/addCart")
    public String addCart(@RequestParam(name="id")String id,HttpSession session){
        User userInfo = (User)session.getAttribute("loginUser");
        if (userInfo == null){
            throw new ServiceException("请先登录，在添加购物车！");
        }
        int i = cartService.addCart(id,userInfo.getId());
        return "redirect:./myCart.action";
    }
    @RequestMapping("/deleteCart")
    public String deleteCart(@RequestParam(name="id")String id){
        int i = cartService.deleteCart(id);
        return "redirect:./myCart.action";
    }
    @RequestMapping("/cart-item-count-modify")
    public String updateCart(@RequestParam(name = "cartItemId") String cartItemId,
                             @RequestParam(name = "count")Integer count,
                             @RequestParam(name = "action")String action){
        if (action.equals("delete")&&count==0){
            throw new ServiceException("商品数量不能再减了");
        }
        int i = cartService.updateCart(cartItemId , count);
        return "redirect:./myCart.action";
    }
}
