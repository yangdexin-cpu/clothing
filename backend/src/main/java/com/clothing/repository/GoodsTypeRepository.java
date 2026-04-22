package com.clothing.repository;

import com.clothing.entity.GoodsType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface GoodsTypeRepository extends JpaRepository<GoodsType, String> {
    List<GoodsType> findByBelongGroupId(String groupId);
}
