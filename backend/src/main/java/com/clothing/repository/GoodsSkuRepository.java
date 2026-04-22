package com.clothing.repository;

import com.clothing.entity.GoodsSku;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface GoodsSkuRepository extends JpaRepository<GoodsSku, String> {
    List<GoodsSku> findByGoodsId(String goodsId);
}
