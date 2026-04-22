package cn.edu.neusoft.clothingmall.entity;
import java.util.Date;
public class Shop {
    /**
     * 店铺id
     */
    private String id;

    /**
     * 店铺注册时间
     */
    private Date createAt;

    /**
     * 店铺名称
     */
    private String name;

    /**
     * 店铺介绍
     */
    private String description;

    /**
     * 店铺营业时间
     */
    private String businessTime;

    /**
     * 联系电话
     */
    private String phone;

    /**
     * 界面主题色
     */
    private String theme;

    /**
     * 店铺所属用户
     */
    private String ownerUser;

    /**
     * 店铺logo图片资源路径
     */
    private String logo;

    /**
     * 是否是自营店的标识
     */
    private Boolean isSelfSupport;

    /**
     * 店铺注册审核状态：0未审核，10店铺被管理员关停，100审核通过
     */
    private Integer checkState;

    /**
     * 店铺营业状态，10已打烊，20营业中
     */
    private Integer businessState;

    public Shop() {
    }

    public Shop(String id, Date createAt, String name, String description, String businessTime, String phone, String theme, String ownerUser, String logo, Boolean isSelfSupport, Integer checkState, Integer businessState) {
        this.id = id;
        this.createAt = createAt;
        this.name = name;
        this.description = description;
        this.businessTime = businessTime;
        this.phone = phone;
        this.theme = theme;
        this.ownerUser = ownerUser;
        this.logo = logo;
        this.isSelfSupport = isSelfSupport;
        this.checkState = checkState;
        this.businessState = businessState;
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

    public String getBusinessTime() {
        return businessTime;
    }

    public void setBusinessTime(String businessTime) {
        this.businessTime = businessTime;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getTheme() {
        return theme;
    }

    public void setTheme(String theme) {
        this.theme = theme;
    }

    public String getOwnerUser() {
        return ownerUser;
    }

    public void setOwnerUser(String ownerUser) {
        this.ownerUser = ownerUser;
    }

    public String getLogo() {
        return logo;
    }

    public void setLogo(String logo) {
        this.logo = logo;
    }

    public Boolean getSelfSupport() {
        return isSelfSupport;
    }

    public void setSelfSupport(Boolean selfSupport) {
        isSelfSupport = selfSupport;
    }

    public Integer getCheckState() {
        return checkState;
    }

    public void setCheckState(Integer checkState) {
        this.checkState = checkState;
    }

    public Integer getBusinessState() {
        return businessState;
    }

    public void setBusinessState(Integer businessState) {
        this.businessState = businessState;
    }

    @Override
    public String toString() {
        return "Shop{" +
                "id='" + id + '\'' +
                ", createAt=" + createAt +
                ", name='" + name + '\'' +
                ", description='" + description + '\'' +
                ", businessTime='" + businessTime + '\'' +
                ", phone='" + phone + '\'' +
                ", theme='" + theme + '\'' +
                ", ownerUser='" + ownerUser + '\'' +
                ", logo='" + logo + '\'' +
                ", isSelfSupport=" + isSelfSupport +
                ", checkState=" + checkState +
                ", businessState=" + businessState +
                '}';
    }
}
