<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户详情</title>
    <%@include file="./common/mall-common.jsp"%>
</head>
<body>
<div class="mall-body container mt-5">
    <div class="card shadow-sm">
        <div class="card-header bg-info text-white">
            <h4 class="mb-0">用户详情</h4>
        </div>
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-6">
                    <p><strong>头像</strong><img src="${pageContext.request.contextPath}${user.avatar}"></p>
                    <p><strong>用户ID:</strong> ${user.id}</p>
                    <p><strong>用户昵称:</strong> ${user.nickname}</p>
                    <p><strong>注册时间:</strong> ${user.createAt}</p>
                </div>
                <div class="col-md-6">
                    <p><strong>账号:</strong> ${user.number}</p>
                    <p><strong>邮箱:</strong> ${user.email}</p>
                    <p><strong>电话:</strong> ${user.phone}</p>
                    <p><strong>性别:</strong> ${user.sex == 1 ? '男' : '女'}</p>
                    <p><strong>是否是超级管理员:</strong> ${user.isSuperAdmin ? '是' : '否'}</p>
                </div>
            </div>
            <hr>
            <div class="d-flex justify-content-end">
                <a href="${pageContext.servletContext.contextPath}/user/management.action" class="btn btn-outline-primary">返回用户管理</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>
