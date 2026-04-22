package com.clothing.service;

import com.clothing.entity.Address;
import com.clothing.repository.AddressRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class AddressService {
    
    @Autowired
    private AddressRepository addressRepository;
    
    public List<Address> findByUserId(String userId) {
        return addressRepository.findByUserId(userId);
    }
    
    public Optional<Address> findById(String id) {
        return addressRepository.findById(id);
    }
    
    @Transactional
    public Address save(Address address) {
        if (address.getId() == null || address.getId().isEmpty()) {
            address.setId(UUID.randomUUID().toString());
        }
        return addressRepository.save(address);
    }
    
    @Transactional
    public void deleteById(String id) {
        addressRepository.deleteById(id);
    }
}
