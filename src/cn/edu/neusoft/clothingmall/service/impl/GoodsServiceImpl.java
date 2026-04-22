package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.clothingmall.dao.*;
import cn.edu.neusoft.clothingmall.dao.impl.*;
import cn.edu.neusoft.clothingmall.entity.*;
import cn.edu.neusoft.clothingmall.service.GoodsService;
import cn.edu.neusoft.framework.db.PageInfo;

import javax.servlet.http.HttpServletRequest;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

public class GoodsServiceImpl implements GoodsService {
    private GoodsDao goodsDao = new GoodsDaoImpl();
    private GoodsSkuDao goodsSkuDao = new GoodsSkuDaoImpl();
    private GoodsSkuImgDao goodsSkuImgDao = new GoodsSkuImgDaoImpl();
    private ShopDao shopDao = new ShopDaoImpl();
    private GoodsDescriptionDao goodsDescriptionDao = new GoodsDescriptionDaoImpl();

    public Goods setGoodsOtherInfo(Goods goods) {
        List<GoodsSku> goodsSkuList = goodsSkuDao.getGoodsSkuListByGoodsId(goods.getId());
        if (goodsSkuList.size() > 0) {
            goodsSkuList = goodsSkuList.stream().map(goodsSku -> {
                List<GoodsSkuImg> goodsSkuImgList = goodsSkuImgDao.getGoodsSkuImgListBySkuId(goodsSku.getId());
                goodsSku.setGoodsSkuImgList(goodsSkuImgList);
                return goodsSku;
            }).collect(Collectors.toList());
            goods.setGoodsSkuList(goodsSkuList);
        }
        Shop shop = shopDao.getShopByShopId(goods.getBelongShopId());
        goods.setBelongShop(shop);
        return goods;
    }

    @Override
    public PageInfo<Goods> searchGoods(String keyword, Integer page, String sort) {
        PageInfo<Goods> goodsList = goodsDao.searchGoodsByName(keyword, page);

        if (goodsList.getList() != null && !goodsList.getList().isEmpty()) {
            List<Goods> newGoods = goodsList.getList().stream()
                    .map(this::setGoodsOtherInfo)
                    .collect(Collectors.toList());

            // 排序逻辑
            if ("price_asc".equals(sort)) {
                newGoods.sort(Comparator.comparing(g -> g.getGoodsSkuList().get(0).getCurrentPrice()));
            } else if ("price_desc".equals(sort)) {
                newGoods.sort((g1, g2) ->
                        g2.getGoodsSkuList().get(0).getCurrentPrice()
                                .compareTo(g1.getGoodsSkuList().get(0).getCurrentPrice())
                );
            }

            goodsList.setList(newGoods);
        }

        return goodsList;
    }

    @Override
    public List<Goods> listLatestGoods() {
        List<Goods> goodsList = goodsDao.listLatestGoods();
        if (goodsList.size() > 0) {
            goodsList = goodsList.stream().map(this::setGoodsOtherInfo).collect(Collectors.toList());
            return goodsList;
        }
        return goodsList;
    }
    @Override
    public List<Goods> listLatestGoods1() {
        List<Goods> goodsList = goodsDao.listLatestGoods1();
        if (goodsList.size() > 0) {
            goodsList = goodsList.stream().map(this::setGoodsOtherInfo).collect(Collectors.toList());
            return goodsList;
        }
        return goodsList;
    }
    @Override
    public PageInfo<Goods> selectGoodsListByShopId(String shopId, String typeId, Integer page) {
        PageInfo<Goods> goodsList = goodsDao.selectGoodsListByShopId(shopId, typeId, page);
        if (goodsList.getList().size() > 0) {
            List<Goods> newGoods = goodsList.getList().stream().map(this::setGoodsOtherInfo).collect(Collectors.toList());
            goodsList.setList(newGoods);
            return goodsList;
        }
        return goodsList;
    }

    @Override
    public Goods searchGoodsByGoodsId(String id) {
        Goods goods = goodsDao.searchGoodsByGoodsId(id);
        GoodsDescription goodsDescription = goodsDescriptionDao.selectGoodsDescriptionByGoodsId(id);
        goods.setGoodsDescription(goodsDescription);
        goods = setGoodsOtherInfo(goods);
        return goods;
    }
}
