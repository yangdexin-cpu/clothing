package cn.edu.neusoft.clothingmall.entity;

import java.util.Date;
import java.util.List;

public class Order {
    /**
     * 订单ID
     */
    private String id;
    /**
     * 订单创建时间
     */
    private Date createAt;
    /**
     * 关联的用户ID
     */
    private String userId;
    /**
     * 总金额
     */
    private Double totalPrice;
    /**
     * 总商品件数
     */
    private Integer totalCount;
    /**
     * 订单状态
     * 0 待支付， 20 已完成
     */
    private Integer state;
    /**
     * 收货地址
     */
    private String address;

    private List<OrderItem> orderItemList;
    private long countdown; // 倒计时秒数

    public long getCountdown() {
        return countdown;
    }

    public void setCountdown(long countdown) {
        this.countdown = countdown;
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

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public Double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(Double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public Integer getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(Integer totalCount) {
        this.totalCount = totalCount;
    }

    public Integer getState() {
        return state;
    }

    public void setState(Integer state) {
        this.state = state;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public List<OrderItem> getOrderItemList() {
        return orderItemList;
    }

    public void setOrderItemList(List<OrderItem> orderItemList) {
        this.orderItemList = orderItemList;
    }

    @Override
    public String toString() {
        return "Order{" +
                "id='" + id + '\'' +
                ", createAt=" + createAt +
                ", userId='" + userId + '\'' +
                ", totalPrice=" + totalPrice +
                ", totalCount=" + totalCount +
                ", state=" + state +
                ", address='" + address + '\'' +
                ", orderItemList=" + orderItemList +
                '}';
    }
}
