<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="mall-header">
    <div class="header-content">
        <img src="${pageContext.servletContext.contextPath}/static/images/clothingmall-logo.png" class="logo-img"/>
        <div class="menu-area">
            <a href="${pageContext.servletContext.contextPath}/index.action" class="menu-item">首页</a>
            <a href="${pageContext.servletContext.contextPath}/myCart.action" class="menu-item">购物车</a>
            <a href="${pageContext.servletContext.contextPath}/myOrder.action" class="menu-item">订单</a>
            <a href="${pageContext.servletContext.contextPath}/showAllShops.action" class="menu-item">店铺</a>
            <a href="${pageContext.servletContext.contextPath}/showAllGoods.action" class="menu-item">商品</a>
        </div>

        <form class="input-group goods-search-bar" action="${pageContext.servletContext.contextPath}/search.action">
            <input type="text" class="form-control" placeholder="搜索商品..." name="keyword"
                   value="${keyword}">
            <button class="btn btn-outline-secondary" type="submit" id="button-addon2">搜索</button>
        </form>
        <c:if test="${empty sessionScope.loginUser}">
        <div class="user-area user-area-not-login">
            <a href="${pageContext.servletContext.contextPath}/edge/register.action" type="button" class="btn btn-outline-primary btn-sm register-btn">立即注册</a>
            <a href="${pageContext.servletContext.contextPath}/edge/login.action" type="button" class="btn btn-outline-success btn-sm login-btn">登录</a>
        </div>
        </c:if>
        <c:if test="${not empty sessionScope.loginUser}">
        <div class="user-area user-area-already-login">
            <img class="avatar-img" src="${pageContext.servletContext.contextPath}/res/user/avatar/091fccf3-f876-4eb4-9f21-a9cc4788fe93.jpeg"/>
            <div class="dropdown">
                <div class="dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                        ${sessionScope.loginUser.nickname}
                    <c:if test="${not empty loginUser and loginUser.isSuperAdmin}">
                        <span class="admin-label">管理员</span>
                    </c:if>
                    <c:if test="${empty loginUser or !loginUser.isSuperAdmin}">
                        <span class="user-label">普通用户</span>
                    </c:if>
                </div>
                <ul class="dropdown-menu">
                    <li><a class="dropdown-item" href="${pageContext.servletContext.contextPath}/address/address-list.action">收货地址管理</a>
                    </li>
                    <c:if test="${not empty loginUser and loginUser.isSuperAdmin}">
                        <li><a class="dropdown-item" href="${pageContext.servletContext.contextPath}/backstage.action">返回后台管理</a>
                        </li>
                    </c:if>
                    <li><a class="dropdown-item" href="${pageContext.servletContext.contextPath}/password/change-password.action">修改密码</a></li>
                    <li>
                        <hr class="dropdown-divider">
                    </li>

                    <li><a class="dropdown-item" data-bs-toggle="modal" data-bs-target="#logoutConfirmModal"
                           href="#">退出登录</a></li>
                </ul>
            </div>
        </div>
        </c:if>
    </div>
    <div class="modal fade" id="logoutConfirmModal">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5">退出登录</h1>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    您确认要退出当前已经登录的用户吗？
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <a href="${pageContext.servletContext.contextPath}/edge/logout.action" type="button" class="btn btn-danger logout-btn">退出登录</a>
                </div>
            </div>
        </div>
    </div>
</div>
<style>
    .admin-label {
        font-weight: bold;
        background: linear-gradient(135deg, #ffcc00, #ff9900);
        padding: 3px 8px;
        border-radius: 12px;
        font-size: 11px;
        margin-left: 8px;
        color: #ffffff;
        text-shadow: 0 1px 2px rgba(0,0,0,0.2);
    }

    .user-label {
        font-weight: bold;
        background: linear-gradient(135deg, var(--theme-color-primary), var(--theme-color-secondary));
        padding: 3px 8px;
        border-radius: 12px;
        font-size: 11px;
        margin-left: 8px;
        color: #ffffff;
    }
    .admin-menu-item {
        font-weight: bold;
        background-color: #ff4d4d;
        color: white;
        padding: 6px 10px;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }

    .admin-menu-item:hover {
        background-color: #e60000;
    }

    .dropdown-menu {
        border: none;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        padding: 8px 0;
    }

    .dropdown-item {
        padding: 10px 20px;
        transition: all 0.3s ease;
        border-radius: 0 8px 8px 0;
        margin: 0 4px;
    }

    .dropdown-item:hover {
        background: linear-gradient(90deg, var(--theme-color-light), transparent);
        color: var(--theme-color-accent);
        padding-left: 28px;
    }

    .dropdown-divider {
        margin: 6px 16px;
        border-color: #f0f0f0;
    }
</style>
