package cn.edu.neusoft.clothingmall.entity;

import java.util.Date;
import java.util.List;

public class Goods {
    /**
     * 商品ID
     */
    private String id;

    /**
     * 商品的创建时间
     */
    private Date createAt;

    /**
     * 所属店铺的ID
     */
    private String belongShopId;

    /**
     * 商品编号
     */
    private String goodsNo;

    /**
     * 商品名称
     */
    private String name;

    /**
     * 商品产地
     */
    private String productionPlace;

    private List<GoodsSku> goodsSkuList;

   private Shop belongShop;

    private String typeId;

    private GoodsDescription goodsDescription;


    public Goods() {
    }

    public Goods(String id, Date createAt, String belongShopId, String goodsNo, String name, String productionPlace, List<GoodsSku> goodsSkuList, Shop belongShop, String typeId, GoodsDescription goodsDescription) {
        this.id = id;
        this.createAt = createAt;
        this.belongShopId = belongShopId;
        this.goodsNo = goodsNo;
        this.name = name;
        this.productionPlace = productionPlace;
        this.goodsSkuList = goodsSkuList;
        this.belongShop = belongShop;
        this.typeId = typeId;
        this.goodsDescription = goodsDescription;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public Date getCreateAt() {
        return createAt;
    }

    public void setCreateAt(Date createAt) {
        this.createAt = createAt;
    }

    public String getBelongShopId() {
        return belongShopId;
    }

    public void setBelongShopId(String belongShopId) {
        this.belongShopId = belongShopId;
    }

    public String getGoodsNo() {
        return goodsNo;
    }

    public void setGoodsNo(String goodsNo) {
        this.goodsNo = goodsNo;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getProductionPlace() {
        return productionPlace;
    }

    public void setProductionPlace(String productionPlace) {
        this.productionPlace = productionPlace;
    }

    public List<GoodsSku> getGoodsSkuList() {
        return goodsSkuList;
    }

    public void setGoodsSkuList(List<GoodsSku> goodsSkuList) {
        this.goodsSkuList = goodsSkuList;
    }

    public Shop getBelongShop() {
        return belongShop;
    }

    public void setBelongShop(Shop belongsShop) {
        this.belongShop = belongsShop;
    }

    public String getTypeId() {
        return typeId;
    }

    public void setTypeId(String typeId) {
        this.typeId = typeId;
    }

    public GoodsDescription getGoodsDescription() {
        return goodsDescription;
    }

    public void setGoodsDescription(GoodsDescription goodsDescription) {
        this.goodsDescription = goodsDescription;
    }

    @Override
    public String toString() {
        return "Goods{" +
                "id='" + id + '\'' +
                ", createAt=" + createAt +
                ", belongShopId='" + belongShopId + '\'' +
                ", goodsNo='" + goodsNo + '\'' +
                ", name='" + name + '\'' +
                ", productionPlace='" + productionPlace + '\'' +
                ", goodsSkuList=" + goodsSkuList +
                ", belongShop=" + belongShop +
                ", typeId='" + typeId + '\'' +
                ", goodsDescription=" + goodsDescription +
                '}';
    }
}
