package cn.edu.neusoft.clothingmall.entity;

import java.math.BigDecimal;
import java.util.List;

public class GoodsSku {
    /**
     * 商品SKU ID
     */
    private String id;

    /**
     * 所属商品的ID
     */
    private String goodsId;

    /**
     * SKU编号
     */
    private String skuNo;

    /**
     * SKU唯一编码，系统根据参数生成，用于判定唯一性
     */
    private String skuUniCode;

    /**
     * SKU备注信息
     */
    private String remark;

    /**
     * SKU库存量
     */
    private Integer inventory;

    /**
     * SKU原价价格
     */
    private BigDecimal originalPrice;

    /**
     * SKU现价价格
     */
    private BigDecimal currentPrice;

    /**
     * 包装尺寸长度
     * 单位：厘米
     */
    private Integer boxSizeLength;

    /**
     * 包装尺寸宽度
     * 单位：厘米
     */
    private Integer boxSizeWidth;

    /**
     * 包装尺寸高度
     * 单位：厘米
     */
    private Integer boxSizeHeight;

    /**
     * 包装重量
     * 单位：克
     */
    private Integer boxWeight;

    private List<GoodsSkuImg> goodsSkuImgList;
    private Goods goods;

    public GoodsSku() {
    }

    public GoodsSku(String id, String goodsId, String skuNo, String skuUniCode, String remark, Integer inventory, BigDecimal originalPrice, BigDecimal currentPrice, Integer boxSizeLength, Integer boxSizeWidth, Integer boxSizeHeight, Integer boxWeight, List<GoodsSkuImg> goodsSkuImgList, Goods goods) {
        this.id = id;
        this.goodsId = goodsId;
        this.skuNo = skuNo;
        this.skuUniCode = skuUniCode;
        this.remark = remark;
        this.inventory = inventory;
        this.originalPrice = originalPrice;
        this.currentPrice = currentPrice;
        this.boxSizeLength = boxSizeLength;
        this.boxSizeWidth = boxSizeWidth;
        this.boxSizeHeight = boxSizeHeight;
        this.boxWeight = boxWeight;
        this.goodsSkuImgList = goodsSkuImgList;
        this.goods = goods;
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

    public String getSkuNo() {
        return skuNo;
    }

    public void setSkuNo(String skuNo) {
        this.skuNo = skuNo;
    }

    public String getSkuUniCode() {
        return skuUniCode;
    }

    public void setSkuUniCode(String skuUniCode) {
        this.skuUniCode = skuUniCode;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public Integer getInventory() {
        return inventory;
    }

    public void setInventory(Integer inventory) {
        this.inventory = inventory;
    }

    public BigDecimal getOriginalPrice() {
        return originalPrice;
    }

    public void setOriginalPrice(BigDecimal originalPrice) {
        this.originalPrice = originalPrice;
    }

    public BigDecimal getCurrentPrice() {
        return currentPrice;
    }

    public void setCurrentPrice(BigDecimal currentPrice) {
        this.currentPrice = currentPrice;
    }

    public Integer getBoxSizeLength() {
        return boxSizeLength;
    }

    public void setBoxSizeLength(Integer boxSizeLength) {
        this.boxSizeLength = boxSizeLength;
    }

    public Integer getBoxSizeWidth() {
        return boxSizeWidth;
    }

    public void setBoxSizeWidth(Integer boxSizeWidth) {
        this.boxSizeWidth = boxSizeWidth;
    }

    public Integer getBoxSizeHeight() {
        return boxSizeHeight;
    }

    public void setBoxSizeHeight(Integer boxSizeHeight) {
        this.boxSizeHeight = boxSizeHeight;
    }

    public Integer getBoxWeight() {
        return boxWeight;
    }

    public void setBoxWeight(Integer boxWeight) {
        this.boxWeight = boxWeight;
    }

    public List<GoodsSkuImg> getGoodsSkuImgList() {
        return goodsSkuImgList;
    }

    public void setGoodsSkuImgList(List<GoodsSkuImg> goodsSkuImgList) {
        this.goodsSkuImgList = goodsSkuImgList;
    }

    public Goods getGoods() {
        return goods;
    }

    public void setGoods(Goods goods) {
        this.goods = goods;
    }

    @Override
    public String toString() {
        return "GoodsSku{" +
                "id='" + id + '\'' +
                ", goodsId='" + goodsId + '\'' +
                ", skuNo='" + skuNo + '\'' +
                ", skuUniCode='" + skuUniCode + '\'' +
                ", remark='" + remark + '\'' +
                ", inventory=" + inventory +
                ", originalPrice=" + originalPrice +
                ", currentPrice=" + currentPrice +
                ", boxSizeLength=" + boxSizeLength +
                ", boxSizeWidth=" + boxSizeWidth +
                ", boxSizeHeight=" + boxSizeHeight +
                ", boxWeight=" + boxWeight +
                ", goodsSkuImgList=" + goodsSkuImgList +
                ", goods=" + goods +
                '}';
    }
}
