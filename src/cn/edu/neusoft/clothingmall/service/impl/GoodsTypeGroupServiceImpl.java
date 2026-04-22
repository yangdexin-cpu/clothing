package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.clothingmall.dao.GoodsTypeDao;
import cn.edu.neusoft.clothingmall.dao.GoodsTypeGroupDao;
import cn.edu.neusoft.clothingmall.dao.impl.GoodsTypeDaoImpl;
import cn.edu.neusoft.clothingmall.dao.impl.GoodsTypeGroupDaoImpl;
import cn.edu.neusoft.clothingmall.entity.GoodsType;
import cn.edu.neusoft.clothingmall.entity.GoodsTypeGroup;
import cn.edu.neusoft.clothingmall.service.GoodsTypeGroupService;

import java.util.List;
import java.util.stream.Collectors;

public class GoodsTypeGroupServiceImpl implements GoodsTypeGroupService {

    GoodsTypeGroupDao goodsTypeGroupDao = new GoodsTypeGroupDaoImpl();

    GoodsTypeDao goodsTypeDao = new GoodsTypeDaoImpl();
    @Override
    public List<GoodsTypeGroup> selectGoodsTypeGroupsByShopId(String shopId) {
        List<GoodsTypeGroup> goodsTypeGroupList = goodsTypeGroupDao.selectGoodsTypeGroupsByShopId(shopId);
        if(goodsTypeGroupList.size()>0){
            goodsTypeGroupList.stream().map(goodsTypeGroup -> {
                List<GoodsType> goodsTypeList = goodsTypeDao.selectGoodsTypeListByGroupId(goodsTypeGroup.getId());
                goodsTypeGroup.setGoodsTypeList(goodsTypeList);
                return goodsTypeGroup;
            }).collect(Collectors.toList());
        }
        return goodsTypeGroupList;
    }
}
