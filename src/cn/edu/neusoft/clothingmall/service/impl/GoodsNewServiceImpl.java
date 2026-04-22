package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.clothingmall.dao.GoodsNewDao;
import cn.edu.neusoft.clothingmall.dao.impl.GoodsNewDaoImpl;
import cn.edu.neusoft.clothingmall.entity.GoodsNew;
import cn.edu.neusoft.clothingmall.service.GoodsNewService;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public class GoodsNewServiceImpl implements GoodsNewService {

    private GoodsNewDao goodsDao = new GoodsNewDaoImpl();

    @Override
    public List<GoodsNew> getGoodsList() {
        return goodsDao.getGoodsList();
    }

    @Override
    public GoodsNew getGoodsById(Integer id) {
        return goodsDao.getGoodsById(id);
    }

    @Override
    public PageInfo<GoodsNew> getAllGoods(Integer page) {
        return goodsDao.getAllGoods(page);
    }

    @Override
    public int insertGoods(GoodsNew goods) {
        return goodsDao.insertGoods(goods);
    }

    @Override
    public void deleteGoods(Integer id) {
        goodsDao.deleteGoods(id);
    }

    @Override
    public int updateGoods(GoodsNew goods) {
        return goodsDao.updateGoods(goods);
    }

    @Override
    public List<GoodsNew> searchGoods(String name) {
        return goodsDao.searchGoods(name);
    }
}
