<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>商品管理</title>
  <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
  <div class="admin-card">
    <h2><i class="fas fa-box"></i>商品管理</h2>
    <form action="${pageContext.request.contextPath}/goodsnew/search.action" method="get">
      <div class="search-bar">
        <input type="text" class="form-control" name="name" placeholder="请输入商品名称" value="${param.name}">
        <button class="btn btn-outline-secondary" type="submit">
          <i class="fas fa-search"></i> 搜索
        </button>
        <a href="${pageContext.request.contextPath}/add-goodsnew.action" class="btn btn-success">
          <i class="fas fa-plus"></i> 添加新商品
        </a>
      </div>
    </form>

    <div class="table-responsive-full">
      <table class="admin-table table table-bordered table-striped">
        <thead>
        <tr>
          <th>#</th>
          <th><i class="fas fa-box"></i> 商品名称</th>
          <th><i class="fas fa-barcode"></i> 编号</th>
          <th><i class="fas fa-tags"></i> 类型</th>
          <th><i class="fas fa-map-marker-alt"></i> 产地</th>
          <th><i class="fas fa-yen-sign"></i> 价格</th>
          <th><i class="fas fa-cog"></i> 操作</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
          <c:when test="${not empty goodsNewList}">
            <c:forEach items="${goodsNewList}" var="goodsNew" varStatus="status">
              <tr>
                <td>${status.index + 1}</td>
                <td class="font-weight-bold">${goodsNew.name}</td>
                <td>${goodsNew.goodsNo}</td>
                <td>${goodsNew.goodsType}</td>
                <td>${goodsNew.productionPlace}</td>
                <td class="text-primary font-weight-bold">${goodsNew.price}</td>
                <td>
                  <div class="btn-group btn-group-sm">
                    <a href="${pageContext.request.contextPath}/goodsnew/detail.action?id=${goodsNew.id}"
                       class="btn btn-info" title="详情" data-toggle="tooltip">
                      <i class="fas fa-info-circle"></i>
                    </a>
                    <a href="${pageContext.request.contextPath}/goodsnew/edit.action?id=${goodsNew.id}"
                       class="btn btn-warning" title="编辑" data-toggle="tooltip">
                      <i class="fas fa-edit"></i>
                    </a>
                    <a href="${pageContext.request.contextPath}/goodsnew/delete.action?id=${goodsNew.id}"
                       class="btn btn-danger"
                       onclick="return confirm('确认删除该商品吗？')"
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
              <td colspan="7">
                <div class="empty-state">
                  <i class="fas fa-box-open"></i>
                  <h3>暂无商品数据</h3>
                  <p>当前没有可显示的商品信息</p>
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
