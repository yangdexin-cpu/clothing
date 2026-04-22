package cn.edu.neusoft.clothingmall.entity;

import java.util.Date;

public class GoodsNew {
    /**
     * 商品id
     */
    private Integer id;

    /**
     * 商品名称
     */
    private String name;

    /**
     * 商品编号
     */
    private String goodsNo;

    /**
     * 商品类型
     */
    private String goodsType;

    /**
     * 生产地
     */
    private String productionPlace;

    /**
     * 备注
     */
    private String remark;

    /**
     * 价格
     */
    private String price;

    public GoodsNew() {
    }

    public GoodsNew(Integer id, String name, String goodsNo, String goodsType, String productionPlace, String remark, String price) {
        this.id = id;
        this.name = name;
        this.goodsNo = goodsNo;
        this.goodsType = goodsType;
        this.productionPlace = productionPlace;
        this.remark = remark;
        this.price = price;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGoodsNo() {
        return goodsNo;
    }

    public void setGoodsNo(String goodsNo) {
        this.goodsNo = goodsNo;
    }

    public String getGoodsType() {
        return goodsType;
    }

    public void setGoodsType(String goodsType) {
        this.goodsType = goodsType;
    }

    public String getProductionPlace() {
        return productionPlace;
    }

    public void setProductionPlace(String productionPlace) {
        this.productionPlace = productionPlace;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public String getPrice() {
        return price;
    }

    public void setPrice(String price) {
        this.price = price;
    }

    @Override
    public String toString() {
        return "GoodsNew{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", goodsNo='" + goodsNo + '\'' +
                ", goodsType='" + goodsType + '\'' +
                ", productionPlace='" + productionPlace + '\'' +
                ", remark='" + remark + '\'' +
                ", price='" + price + '\'' +
                '}';
    }
}
