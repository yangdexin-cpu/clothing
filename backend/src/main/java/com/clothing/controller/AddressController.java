package com.clothing.controller;

import com.clothing.common.Result;
import com.clothing.entity.Address;
import com.clothing.service.AddressService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/address")
@CrossOrigin(origins = "http://localhost:5173")
public class AddressController {
    
    @Autowired
    private AddressService addressService;
    
    @GetMapping
    public Result<List<Address>> getAddresses(@AuthenticationPrincipal UserDetails userDetails) {
        if (userDetails == null) {
            return Result.error("请先登录");
        }
        List<Address> addresses = addressService.findByUserId(userDetails.getUsername());
        return Result.success(addresses);
    }
    
    @PostMapping
    public Result<Address> createAddress(@AuthenticationPrincipal UserDetails userDetails,
                                          @RequestBody Address address) {
        if (userDetails == null) {
            return Result.error("请先登录");
        }
        address.setUserId(userDetails.getUsername());
        Address saved = addressService.save(address);
        return Result.success(saved);
    }
    
    @PutMapping("/{id}")
    public Result<Address> updateAddress(@PathVariable String id,
                                          @RequestBody Address address) {
        address.setId(id);
        Address saved = addressService.save(address);
        return Result.success(saved);
    }
    
    @DeleteMapping("/{id}")
    public Result<Void> deleteAddress(@PathVariable String id) {
        addressService.deleteById(id);
        return Result.success();
    }
}
