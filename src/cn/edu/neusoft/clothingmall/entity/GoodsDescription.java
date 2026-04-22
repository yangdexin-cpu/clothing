package cn.edu.neusoft.clothingmall.entity;

public class GoodsDescription {
    /**
     * 主键
     */
    private String id;


    /**
     * 所属商品的ID
     */
    private String goodsId;

    /**
     * 介绍内容的正文详情
     * 富文本字符串
     */
    private String descriptionContent;

    /**
     * 介绍内容的正文详情
     * 富文本原始数据
     */
    private String descriptionData;



    public GoodsDescription() {
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getGoodsId() {
        return goodsId;
    }

    public void setGoodsId(String goodsId) {
        this.goodsId = goodsId;
    }

    public String getDescriptionContent() {
        return descriptionContent;
    }

    public void setDescriptionContent(String descriptionContent) {
        this.descriptionContent = descriptionContent;
    }

    public String getDescriptionData() {
        return descriptionData;
    }

    public void setDescriptionData(String descriptionData) {
        this.descriptionData = descriptionData;
    }

    @Override
    public String toString() {
        return "GoodsDescription{" +
                "id='" + id + '\'' +
                ", goodsId='" + goodsId + '\'' +
                ", descriptionContent='" + descriptionContent + '\'' +
                ", descriptionData='" + descriptionData + '\'' +
                '}';
    }
}
