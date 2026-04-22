package com.clothing.repository;

import com.clothing.entity.GoodsSkuImg;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface GoodsSkuImgRepository extends JpaRepository<GoodsSkuImg, String> {
    List<GoodsSkuImg> findBySkuId(String skuId);
    List<GoodsSkuImg> findByBelongGoodsId(String goodsId);
}
