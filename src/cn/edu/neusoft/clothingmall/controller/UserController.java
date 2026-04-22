package cn.edu.neusoft.clothingmall.controller;

import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.clothingmall.service.UserService;
import cn.edu.neusoft.clothingmall.service.impl.UserServiceImpl;

import javax.servlet.http.HttpServletRequest;

@Controller
@RequestMapping("/user")
public class UserController {

    private UserService userService = new UserServiceImpl();

    @RequestMapping("/management")
    public ModelAndView userManagement(HttpServletRequest request,
                                       @RequestParam(name = "page", defaultValue = "1") Integer page) {
        ModelAndView mv = new ModelAndView("user-management");
        mv.addObject("userList", userService.getAllUsers());
        return mv;
    }

    @RequestMapping("/detail")
    public ModelAndView userDetail(@RequestParam(name = "id") String id) {
        ModelAndView mv = new ModelAndView("user-detail");
        mv.addObject("user", userService.getUserById(id));
        return mv;
    }

    @RequestMapping("/delete")
    public String userDelete(@RequestParam(name = "id") String id) {
        userService.deleteUser(id);
        return "redirect:./management.action";
    }

    @RequestMapping("/add")
    public ModelAndView userAdd() {
        return new ModelAndView("user-add");
    }

    @RequestMapping("/edit")
    public ModelAndView userEdit(@RequestParam(name = "id") String id) {
        ModelAndView mv = new ModelAndView("user-edit");
        mv.addObject("user", userService.getUserById(id));
        return mv;
    }

    @RequestMapping("/update")
    public String userUpdate(
            @RequestParam(name = "id") String id,
            @RequestParam(name = "nickname") String nickname,
            @RequestParam(name = "email") String email,
            @RequestParam(name = "phone") String phone,
            @RequestParam(name = "sex") Integer sex,
            @RequestParam(name = "isSuperAdmin") Boolean isSuperAdmin) {

        User user = new User();
        user.setId(id);
        user.setNickname(nickname);
        user.setEmail(email);
        user.setPhone(phone);
        user.setSex(sex != null ? sex : 2); // 默认“保密”
        user.setIsSuperAdmin(isSuperAdmin != null && isSuperAdmin);

        userService.updateUser(user);
        return "redirect:./management.action";
    }

    @RequestMapping("/insert")
    public String userInsert(User user, @RequestParam(name = "id") String id) {
        String s = null;
        User userInfo = userService.existUser(user.getNumber());
        if (userInfo != null) {
            throw new RuntimeException("用户账号已经存在，请重新输入");
        }
        if (!user.getPassword().equals(user.getPasswordConfirm())) {
            throw new RuntimeException("两次输入的密码不一致");
        }
        int i = userService.insertUser(user);
        if (i > 0) {
            s = "redirect:./management.action?id=" + id;
        }
        return s;
    }

    @RequestMapping("/search")
    public ModelAndView userSearch(
            @RequestParam(name = "username") String username,
            @RequestParam(name = "nickname") String nickname) {
        ModelAndView mv = new ModelAndView("user-management");
        mv.addObject("userList", userService.searchUsers(username, nickname));
        return mv;
    }
}
