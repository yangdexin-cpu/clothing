package cn.edu.neusoft.clothingmall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.model.ModelAndView;

@Controller
public class Backstage {
    @RequestMapping("/backstage")
    public ModelAndView backstage(){
        ModelAndView modelAndView = new ModelAndView("backstage");
        return modelAndView;
    }
}
