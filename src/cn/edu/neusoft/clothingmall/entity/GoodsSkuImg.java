package cn.edu.neusoft.clothingmall.entity;

import java.util.Date;

public class GoodsSkuImg {
    /**
     * SKU图片ID
     */
    private String id;

    /**
     * 图片上传时间
     */
    private Date createAt;

    /**
     * 所属商品ID
     */
    private String belongGoodsId;

    /**
     * 所属SKU ID
     */
    private String skuId;

    /**
     * 图片资源路径
     */
    private String image;

    public GoodsSkuImg() {
    }

    public GoodsSkuImg(String id, Date createAt, String belongGoodsId, String skuId, String image) {
        this.id = id;
        this.createAt = createAt;
        this.belongGoodsId = belongGoodsId;
        this.skuId = skuId;
        this.image = image;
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

    public String getBelongGoodsId() {
        return belongGoodsId;
    }

    public void setBelongGoodsId(String belongGoodsId) {
        this.belongGoodsId = belongGoodsId;
    }

    public String getSkuId() {
        return skuId;
    }

    public void setSkuId(String skuId) {
        this.skuId = skuId;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    @Override
    public String toString() {
        return "GoodsSkuImg{" +
                "id='" + id + '\'' +
                ", createAt=" + createAt +
                ", belongGoodsId='" + belongGoodsId + '\'' +
                ", skuId='" + skuId + '\'' +
                ", image='" + image + '\'' +
                '}';
    }
}
