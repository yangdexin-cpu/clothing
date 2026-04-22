<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>店铺管理</title>
    <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
    <div class="admin-card">
        <h2><i class="fas fa-store"></i>店铺管理</h2>
        <form action="${pageContext.servletContext.contextPath}/shop/search.action" method="get">
            <div class="search-bar">
                <input type="text" name="name" class="form-control" placeholder="请输入店铺名称" value="${param.name}" />
                <button class="btn btn-outline-secondary" type="submit"><i class="fas fa-search"></i>查询</button>
                <a href="${pageContext.servletContext.contextPath}/add-shop.action" class="btn btn-success"><i class="fas fa-store-alt"></i>添加新店铺</a>
            </div>
        </form>

        <div class="table-responsive-full">
            <table class="admin-table table table-striped table-bordered table-hover table-sm">
                <thead class="table-dark">
                <tr>
                    <th>#</th>
                    <th><i class="fas fa-store"></i>店铺名称</th>
                    <th><i class="fas fa-calendar-alt"></i>创建时间</th>
                    <th><i class="fas fa-phone"></i>联系电话</th>
                    <th><i class="fas fa-user-shield"></i>是否自营</th>
                    <th><i class="fas fa-cog"></i>操作</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${not empty shopList}">
                        <c:forEach items="${shopList}" var="shop" varStatus="status">
                            <tr>
                                <td>${status.index + 1}</td>
                                <td class="font-weight-bold">${shop.name}</td>
                                <td>${shop.createAt}</td>
                                <td><a href="tel:${shop.phone}" class="text-primary">${shop.phone}</a></td>
                                <td>
                                    <span class="badge ${shop.selfSupport ? 'badge-success' : 'badge-secondary'}">
                                            ${shop.selfSupport ? '是' : '否'}
                                    </span>
                                </td>
                                <td>
                                    <div class="btn-group btn-group-sm" role="group">
                                        <a href="${pageContext.servletContext.contextPath}/shop/detail.action?id=${shop.id}"
                                           class="btn btn-info" title="详情" data-toggle="tooltip">
                                            <i class="fas fa-info-circle"></i>
                                        </a>
                                        <a href="${pageContext.servletContext.contextPath}/shop/edit.action?id=${shop.id}"
                                           class="btn btn-warning" title="编辑" data-toggle="tooltip">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <a href="${pageContext.servletContext.contextPath}/shop/delete.action?id=${shop.id}"
                                           class="btn btn-danger"
                                           onclick="return confirm('确认要删除【${shop.name}】店铺吗？此操作不可恢复！')"
                                           title="删除" data-toggle="tooltip">
                                            <i class="fas fa-trash-alt"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="6">
                                <div class="empty-state">
                                    <i class="fas fa-store-slash"></i>
                                    <h3>暂无店铺数据</h3>
                                    <p>当前没有可显示的店铺信息，点击"添加新店铺"按钮创建一个</p>
                                    <a href="${pageContext.servletContext.contextPath}/add-shop.action" class="btn btn-success"><i class="fas fa-store-alt"></i>添加新店铺</a>
                                </div>
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
