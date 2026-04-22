package cn.edu.neusoft.clothingmall.entity;

public class OrderItem {
    /**
     * 订单购买条目ID
     */
    private String id;
    /**
     * 所属用户ID
     */
    private String orderId;
    /**
     * 关联的SKU ID
     */
    private String skuId;
    /**
     * SKU购买的数量
     */
    private Integer count;

    private Goods goods;
    /**
     * 关联的商品SKU
     */
    private GoodsSku goodsSku;
    private Shop shop;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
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

    public Goods getGoods() {
        return goods;
    }

    public void setGoods(Goods goods) {
        this.goods = goods;
    }

    public GoodsSku getGoodsSku() {
        return goodsSku;
    }

    public void setGoodsSku(GoodsSku goodsSku) {
        this.goodsSku = goodsSku;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    @Override
    public String toString() {
        return "OrderItem{" +
                "id='" + id + '\'' +
                ", orderId='" + orderId + '\'' +
                ", skuId='" + skuId + '\'' +
                ", count=" + count +
                ", goods=" + goods +
                ", goodsSku=" + goodsSku +
                ", shop=" + shop +
                '}';
    }
}
