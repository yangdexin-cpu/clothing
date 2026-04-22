package com.clothing.repository;

import com.clothing.entity.Goods;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface GoodsRepository extends JpaRepository<Goods, String> {
    List<Goods> findTop6ByOrderByCreateAtDesc();
    
    @Query("SELECT g FROM Goods g WHERE g.name LIKE %?1% OR g.goodsNo LIKE %?1%")
    List<Goods> searchByKeyword(String keyword);
    
    List<Goods> findByBelongShopId(String shopId);
}
