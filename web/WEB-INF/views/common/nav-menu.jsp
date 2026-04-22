<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Noto+Sans+SC:wght@300;400;500;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/common/admin-common.css">

<div class="admin-header">
    <div class="header-content">
        <div class="logo-area">
            <i class="fas fa-tachometer-alt"></i>
            <span>后台管理系统</span>
        </div>
        <div class="menu-area">
            <a href="${pageContext.servletContext.contextPath}/backstage.action" class="menu-item">
                <i class="fas fa-home"></i> 首页
            </a>
            <a href="${pageContext.servletContext.contextPath}/user/management.action" class="menu-item">
                <i class="fas fa-users"></i> 用户管理
            </a>
            <a href="${pageContext.servletContext.contextPath}/goodsnew/list.action" class="menu-item">
                <i class="fas fa-box"></i> 商品管理
            </a>
            <a href="${pageContext.servletContext.contextPath}/shop/list.action" class="menu-item">
                <i class="fas fa-store"></i> 店铺管理
            </a>
        </div>

        <c:if test="${not empty sessionScope.loginUser}">
            <div class="user-area">
                <img class="avatar-img" src="${pageContext.request.contextPath}${sessionScope.loginUser.avatar}"/>
                <div class="dropdown">
                    <button class="dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                            ${sessionScope.loginUser.nickname}
                        <c:if test="${sessionScope.loginUser.isSuperAdmin}">
                            <span class="badge">管理员</span>
                        </c:if>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li>
                            <hr class="dropdown-divider">
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.servletContext.contextPath}/password/change-password.action">
                                <i class="fas fa-key"></i> 修改密码
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.servletContext.contextPath}/index.action">
                                <i class="fas fa-shopping-bag"></i> 返回商城页面
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" data-bs-toggle="modal" data-bs-target="#logoutConfirmModal" href="#">
                                <i class="fas fa-sign-out-alt"></i> 退出登录
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </c:if>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-toggle="tooltip"]'));
        tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
</script>

<div class="modal fade" id="logoutConfirmModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">退出登录</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                您确认要退出当前已经登录的用户吗？
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">取消</button>
                <a href="${pageContext.servletContext.contextPath}/edge/logout.action" type="button" class="btn btn-danger">退出登录</a>
            </div>
        </div>
    </div>
</div>
