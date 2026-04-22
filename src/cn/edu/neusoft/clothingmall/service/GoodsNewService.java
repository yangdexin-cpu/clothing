package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.clothingmall.entity.GoodsNew;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public interface GoodsNewService {
    /**
     * 获取所有商品列表（按ID升序）
     */
    List<GoodsNew> getGoodsList();

    /**
     * 根据商品ID查询商品信息
     */
    GoodsNew getGoodsById(Integer id);

    /**
     * 分页查询商品信息
     */
    PageInfo<GoodsNew> getAllGoods(Integer page);

    /**
     * 插入新商品
     */
    int insertGoods(GoodsNew goods);

    /**
     * 删除商品
     */
    void deleteGoods(Integer id);

    /**
     * 更新商品信息
     */
    int updateGoods(GoodsNew goods);

    /**
     * 根据名称模糊查询商品
     */
    List<GoodsNew> searchGoods(String name);
}
