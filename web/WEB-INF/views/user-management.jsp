<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户管理</title>
    <%@include file="./common/mall-common.jsp"%>
    <!-- 页面主体样式 -->
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/user-management.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/user-management.js" type="text/javascript"></script>
</head>
<body>
<!-- 引入公共导航栏 -->
<%@include file="./common/nav-menu.jsp"%>
<div class="mall-body">
    <div class="user-management">
        <h2>用户管理</h2>
        <form action="${pageContext.servletContext.contextPath}/user/search.action" method="get">
            <div class="shop-search-bar">
            <input type="text" name="username" placeholder="请输入昵称" class="form-control" value="${param.username}" />
            <input type="text" name="nickname" placeholder="请输入用户名" class="form-control" value="${param.nickname}"/>
            <button class="btn btn-outline-secondary" type="submit"> <i class="fas fa-search"></i>立即查询</button>
            <a href="${pageContext.servletContext.contextPath}/user/add.action" class="btn btn-success"><i class="fas fa-store-alt"></i>添加新用户</a>
            </div>
        </form>
        <div class="table-responsive-full">
            <table id="userTable" class="table table-striped table-bordered table-hover table-sm text-center">
                <thead class="table-dark">
                <tr>
                    <th>#</th>
                    <th>用户昵称</th>
                    <th>注册时间</th>
                    <th>账号</th>
                    <th>邮箱</th>
                    <th>电话</th>
                    <th>性别</th>
                    <th>超级管理员</th>
                    <th>操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${userList}" var="user" varStatus="status">
                    <tr>
                        <td>${status.index + 1}</td>
                        <td>${user.nickname}</td>
                        <td>${user.createAt}</td>
                        <td>${user.number}</td>
                        <td>${user.email}</td>
                        <td>${user.phone}</td>
                        <td>${user.sex == 1 ? '男' : '女'}</td>
                        <td>${user.isSuperAdmin ? '是' : '否'}</td>
                        <td>
                            <div class="btn-group btn-group-sm" role="group">
                                <a href="${pageContext.servletContext.contextPath}/user/detail.action?id=${user.id}" class="btn btn-info">详情</a>
                                <a href="${pageContext.servletContext.contextPath}/user/edit.action?id=${user.id}" class="btn btn-warning">修改</a>
                                <a href="${pageContext.servletContext.contextPath}/user/delete.action?id=${user.id}" class="btn btn-danger" onclick="return confirm('确认要删除吗？')">删除</a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
