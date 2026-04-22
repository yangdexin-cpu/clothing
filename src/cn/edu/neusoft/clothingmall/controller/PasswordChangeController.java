package cn.edu.neusoft.clothingmall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.framework.utils.MD5Util;
import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.clothingmall.service.UserService;
import cn.edu.neusoft.clothingmall.service.impl.UserServiceImpl;
import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/password")
public class PasswordChangeController {
    private UserService userService = new UserServiceImpl();

    @RequestMapping("/change-password")
    public ModelAndView showChangePasswordForm() {
        return new ModelAndView("password/password-change");
    }

    @RequestMapping("/update-password")
    public String updatePassword(
            @RequestParam(name = "oldPassword") String oldPassword,
            @RequestParam(name = "newPassword") String newPassword,
            HttpSession session) {

        User user = (User) session.getAttribute("loginUser");
        if (user == null) {
            throw new RuntimeException("请先登录");
        }

        // 验证旧密码是否正确
        if (!MD5Util.check(oldPassword, user.getPasswordSecret())) {
            throw new RuntimeException("原密码不正确");
        }

        // 更新密码
        user.setPassword(newPassword);
        int result = userService.updateUserPassoword(user);

        if (result > 0) {
            // 密码修改成功后重新登录
            session.invalidate(); // 清除会话
            return "redirect:../edge/login.action";
        } else {
            throw new RuntimeException("密码更新失败");
        }
    }
}
