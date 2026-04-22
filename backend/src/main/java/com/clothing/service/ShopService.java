package com.clothing.service;

import com.clothing.entity.Shop;
import com.clothing.repository.ShopRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ShopService {
    
    @Autowired
    private ShopRepository shopRepository;
    
    public List<Shop> findAllActiveShops() {
        return shopRepository.findByCheckStateAndBusinessState(100, 20);
    }
    
    public List<Shop> findHotShops() {
        return shopRepository.findTop7ByCheckStateAndBusinessStateOrderByCreateAtDesc(100, 20);
    }
    
    public Optional<Shop> findById(String id) {
        return shopRepository.findById(id);
    }
    
    public List<Shop> findAll() {
        return shopRepository.findAll();
    }
    
    public Shop save(Shop shop) {
        return shopRepository.save(shop);
    }
    
    public void deleteById(String id) {
        shopRepository.deleteById(id);
    }
}
