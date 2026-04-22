<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户管理</title>
    <%@include file="./common/mall-common.jsp"%>
</head>
<body>
<%@include file="./common/nav-menu.jsp"%>

<div class="mall-body">
    <div class="admin-card">
        <h2><i class="fas fa-users"></i>用户管理</h2>
        <form action="${pageContext.servletContext.contextPath}/user/search.action" method="get">
            <div class="search-bar">
                <input type="text" name="username" placeholder="请输入昵称" class="form-control" value="${param.username}" />
                <input type="text" name="nickname" placeholder="请输入用户名" class="form-control" value="${param.nickname}"/>
                <button class="btn btn-outline-secondary" type="submit">
                    <i class="fas fa-search"></i>立即查询
                </button>
                <a href="${pageContext.servletContext.contextPath}/user/add.action" class="btn btn-success">
                    <i class="fas fa-user-plus"></i>添加新用户
                </a>
            </div>
        </form>
        <div class="table-responsive-full">
            <table class="admin-table table table-striped table-bordered table-hover table-sm text-center">
                <thead class="table-dark">
                <tr>
                    <th>#</th>
                    <th><i class="fas fa-user"></i> 用户昵称</th>
                    <th><i class="fas fa-calendar-alt"></i> 注册时间</th>
                    <th><i class="fas fa-id-card"></i> 账号</th>
                    <th><i class="fas fa-envelope"></i> 邮箱</th>
                    <th><i class="fas fa-phone"></i> 电话</th>
                    <th><i class="fas fa-venus-mars"></i> 性别</th>
                    <th><i class="fas fa-user-shield"></i> 超级管理员</th>
                    <th><i class="fas fa-cog"></i> 操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${userList}" var="user" varStatus="status">
                    <tr>
                        <td>${status.index + 1}</td>
                        <td class="font-weight-bold">${user.nickname}</td>
                        <td>${user.createAt}</td>
                        <td>${user.number}</td>
                        <td>${user.email}</td>
                        <td><a href="tel:${user.phone}" class="text-primary">${user.phone}</a></td>
                        <td>
                            <span class="badge ${user.sex == 1 ? 'badge-info' : 'badge-secondary'}">
                                ${user.sex == 1 ? '男' : '女'}
                            </span>
                        </td>
                        <td>
                            <span class="badge ${user.isSuperAdmin ? 'badge-success' : 'badge-secondary'}">
                                ${user.isSuperAdmin ? '是' : '否'}
                            </span>
                        </td>
                        <td>
                            <div class="btn-group btn-group-sm" role="group">
                                <a href="${pageContext.servletContext.contextPath}/user/detail.action?id=${user.id}"
                                   class="btn btn-info" title="详情" data-toggle="tooltip">
                                    <i class="fas fa-info-circle"></i>
                                </a>
                                <a href="${pageContext.servletContext.contextPath}/user/edit.action?id=${user.id}"
                                   class="btn btn-warning" title="编辑" data-toggle="tooltip">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a href="${pageContext.servletContext.contextPath}/user/delete.action?id=${user.id}"
                                   class="btn btn-danger"
                                   onclick="return confirm('确认要删除吗？')"
                                   title="删除" data-toggle="tooltip">
                                    <i class="fas fa-trash-alt"></i>
                                </a>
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
