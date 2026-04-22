package cn.edu.neusoft.clothingmall.entity;

/**
 * 购物车条目数据
 *
 * @author lemonit.cn-liuri
 */

public class Cart {
    /**
     * 购物车条目ID
     */
    private String id;
    /**
     * 所属用户ID
     */
    private String userId;
    /**
     * 关联的SKU ID
     */
    private String skuId;
    /**
     * 加购的数量
     */
    private Integer count;

    private GoodsSku goodsSku;

    private Goods goods;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getSkuId() {
        return skuId;
    }

    public void setSkuId(String skuId) {
        this.skuId = skuId;
    }

    public Integer getCount() {
        return count;
    }

    public void setCount(Integer count) {
        this.count = count;
    }

    public GoodsSku getGoodsSku() {
        return goodsSku;
    }

    public void setGoodsSku(GoodsSku goodsSku) {
        this.goodsSku = goodsSku;
    }

    public Goods getGoods() {
        return goods;
    }

    public void setGoods(Goods goods) {
        this.goods = goods;
    }
}
