package cn.edu.neusoft.clothingmall.entity;

import java.util.Date;
import java.util.List;

public class GoodsTypeGroup {
    /**
     * 商品分类组主键
     */
    private String id;

    /**
     * 商品分类组的创建时间
     */
    private Date createAt;

    /**
     * 商品分类组所属的商铺主键
     */
    private String belongShopId;

    /**
     * 商品分类组名称
     */
    private String name;

    /**
     * 商品分类组介绍
     */
    private String description;

    /**
     * 商品分类组排序编号
     */
    private Integer sort;

    private List <GoodsType> goodsTypeList;

    public GoodsTypeGroup() {
    }

    public GoodsTypeGroup(List<GoodsType> goodsTypeList) {
        this.goodsTypeList = goodsTypeList;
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

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Integer getSort() {
        return sort;
    }

    public void setSort(Integer sort) {
        this.sort = sort;
    }

    public List<GoodsType> getGoodsTypeList() {
        return goodsTypeList;
    }

    public void setGoodsTypeList(List<GoodsType> goodsTypeList) {
        this.goodsTypeList = goodsTypeList;
    }

    @Override
    public String toString() {
        return "GoodsTypeGroup{" +
                "id='" + id + '\'' +
                ", createAt=" + createAt +
                ", belongShopId='" + belongShopId + '\'' +
                ", name='" + name + '\'' +
                ", description='" + description + '\'' +
                ", sort=" + sort +
                ", goodsTypeList=" + goodsTypeList +
                '}';
    }
}
