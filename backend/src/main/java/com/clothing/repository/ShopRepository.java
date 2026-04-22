package com.clothing.repository;

import com.clothing.entity.Shop;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ShopRepository extends JpaRepository<Shop, String> {
    List<Shop> findByCheckStateAndBusinessState(Integer checkState, Integer businessState);
    List<Shop> findTop7ByCheckStateAndBusinessStateOrderByCreateAtDesc(Integer checkState, Integer businessState);
}
