package cn.edu.neusoft.clothingmall.entity;



import cn.edu.neusoft.framework.utils.MD5Util;

import java.util.Date;

/**
 * 用户实体
 *
 * @author Jason
 */

public class User {
    /**
     * 用户主键
     */
    private String id;

    /**
     * 用户是创建日期
     */
    private Date createAt;

    /**
     * 用户账号
     */
    private String number;
	/**
	 * 密码明文
	 */
	private String password;
    /**
     * 密码密文
     */
    private String passwordSecret;

    /**
     * 用户电子邮件地址
     */
    private String email;

    /**
     * 用户昵称
     */
    private String nickname;

    /**
     * 用户头像资源
     */
    private String avatar;

    /**
     * 用户手机号码
     */
    private String phone;


	/**
     * 是否是平台超级管理员
     */
    private Boolean isSuperAdmin;

    /**
     * 用户性别
     * 0 女 1 男 2 保密
     */
    private Integer sex;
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

	public String getNumber() {
		return number;
	}

	public void setNumber(String number) {
		this.number = number;
	}

	public String getPasswordSecret() {
		return passwordSecret;
	}

	public void setPasswordSecret(String passwordSecret) {
		this.passwordSecret = passwordSecret;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getNickname() {
		return nickname;
	}

	public void setNickname(String nickname) {
		this.nickname = nickname;
	}

	public String getAvatar() {
		return avatar;
	}

	public void setAvatar(String avatar) {
		this.avatar = avatar;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public Boolean getIsSuperAdmin() {
		return isSuperAdmin;
	}

	public void setIsSuperAdmin(Boolean isSuperAdmin) {
		this.isSuperAdmin = isSuperAdmin;
	}

	public Integer getSex() {
		return sex;
	}

	public void setSex(Integer sex) {
		this.sex = sex;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	private String passwordConfirm;

	public String getPasswordConfirm() {
		return passwordConfirm;
	}

	public void setPasswordConfirm(String passwordConfirm) {
		this.passwordConfirm = passwordConfirm;
	}



	@Override
	public String toString() {
		return "User [id=" + id + ", createAt=" + createAt + ", number=" + number + ", passwordSecret=" + passwordSecret
				+ ", email=" + email + ", nickname=" + nickname + ", avatar=" + avatar + ", phone=" + phone
				+ ", isSuperAdmin=" + isSuperAdmin + ", sex=" + sex + "]";
	}
	
}