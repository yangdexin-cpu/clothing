package cn.edu.neusoft.clothingmall.controller;
import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.enums.RequestMethod;
import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.clothingmall.service.UserService;
import cn.edu.neusoft.clothingmall.service.impl.UserServiceImpl;
import cn.edu.neusoft.framework.utils.MD5Util;
import javax.servlet.http.HttpSession;
@Controller
@RequestMapping("/edge")
public class EdgeController {
    UserService userService = new UserServiceImpl();
    @RequestMapping("/register")
    public ModelAndView register() {
        return new ModelAndView("edge/register");
    }
    @RequestMapping("/register-complete")
    public ModelAndView registerComplete(User user) {
        ModelAndView modelAndView = new ModelAndView("edge/register");
        User userInfo = userService.existUser(user.getNumber());
        if (userInfo != null) {
            throw new ServiceException("用户账号已经存在，请重新输入");
        }
        if (!user.getPassword().equals(user.getPasswordConfirm())) {
            throw new ServiceException("两次输入的密码不一致");

        }
        int i = userService.insertUser(user);
        if (i > 0) {
            ModelAndView mv = new ModelAndView("edge/register-complete");
            return mv;
        }
        return modelAndView;
    }
    @RequestMapping(value = "/login", methods = RequestMethod.GET)
    public ModelAndView login() {
        ModelAndView modelAndView = new ModelAndView("edge/login");
        return modelAndView;
    }

    @RequestMapping(value = "/login", methods = RequestMethod.POST)
    public String loginon(User user, HttpSession session) {
        User userInfo = userService.getUser(user);
        if (userInfo != null) {
            session.setAttribute("loginUser", userInfo);

            // 判断是否是超级管理员
            if (Boolean.TRUE.equals(userInfo.getIsSuperAdmin())) {
                return "redirect:../backstage.action"; // 跳转到后台管理页面
            } else {
                return "redirect:../index.action"; // 普通用户跳转到首页
            }
        } else {
            return "redirect:./login.action";
        }
    }
    @RequestMapping(value="/logout",methods= {RequestMethod.GET})
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:./login.action";
    }
}