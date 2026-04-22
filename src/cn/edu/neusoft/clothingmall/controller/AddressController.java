package cn.edu.neusoft.clothingmall.controller;
import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.clothingmall.entity.Address;
import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.clothingmall.service.AddressService;
import cn.edu.neusoft.clothingmall.service.impl.AddressServiceImpl;
import cn.edu.neusoft.clothingmall.utils.StringUtils;
import javax.servlet.http.HttpSession;
@Controller
@RequestMapping("/address")
public class AddressController {
    AddressService addressService = new AddressServiceImpl();
    @RequestMapping("/address-list")
    public ModelAndView getAddressList(HttpSession session, @RequestParam(name="page",defaultValue = "1") Integer page){
     ModelAndView modelAndView = new ModelAndView("address/address-list");
        User userInfo =(User) session.getAttribute("loginUser");
        if (userInfo != null){
            String userId = userInfo.getId();
            PageInfo<Address> addressPageInfo = addressService.selectAddressPageListByUserId(userId , page) ;
            modelAndView.addObject("addressList", addressPageInfo);
        }
        return modelAndView;
    }
    @RequestMapping("/addAddress")
    public String updateAddress(HttpSession session,Address address){
        User userInfo =(User) session.getAttribute("loginUser");
        if (userInfo!=null){
            address.setUserId(userInfo.getId());
            String addressId = address.getId();
            if (StringUtils.isEmpty(addressId)){
                int insertCnt = addressService.insertAddress(address);
            }else {
                int updateCnt = addressService.updateAddress(address);
            }
        }
        return "redirect:./address-list.action";
    }
    @RequestMapping("/deleteAddress")
    public String deleteAddress(HttpSession session, Address address) {
        User userInfo = (User) session.getAttribute("loginUser");
        address.setUserId(userInfo.getId());
        String addressId = address.getId();
        if (!StringUtils.isEmpty(addressId)) {
            addressService.deleteAddress(addressId);
        }
        return "redirect:./address-list.action";
    }
}
