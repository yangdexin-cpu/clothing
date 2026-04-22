package cn.edu.neusoft.clothingmall.entity;

import java.util.Date;

public class GoodsType {
    /**
     * 商品分类ID
     */
    private String id;

    /**
     * 商品分类创建时间
     */
    private Date createAt;


    /**
     * 所属分类组ID
     */
    private String belongGroupId;

    /**
     * 分类名称
     */
    private String name;

    /**
     * 分类介绍
     */
    private String description;

    /**
     * 分类图片资源路径
     */
    private String image;

    /**
     * 分类排序编号
     */
    private Integer sort;

    public GoodsType() {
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

    public String getBelongGroupId() {
        return belongGroupId;
    }

    public void setBelongGroupId(String belongGroupId) {
        this.belongGroupId = belongGroupId;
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

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public Integer getSort() {
        return sort;
    }

    public void setSort(Integer sort) {
        this.sort = sort;
    }

    public GoodsType(String id, Date createAt, String belongGroupId, String name, String description, String image, Integer sort) {
        this.id = id;
        this.createAt = createAt;
        this.belongGroupId = belongGroupId;
        this.name = name;
        this.description = description;
        this.image = image;
        this.sort = sort;
    }

    @Override
    public String toString() {
        return "GoodsType{" +
                "id='" + id + '\'' +
                ", createAt=" + createAt +
                ", belongGroupId='" + belongGroupId + '\'' +
                ", name='" + name + '\'' +
                ", description='" + description + '\'' +
                ", image='" + image + '\'' +
                ", sort=" + sort +
                '}';
    }
}
