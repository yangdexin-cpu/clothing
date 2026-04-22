<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>商品管理</title>
  <%@include file="../common/mall-common.jsp"%>
  <style>
    /* 可复用 shop-management.jsp 中的样式 */
    .table-responsive-full {
      overflow-x: auto;
      border-radius: 0.75rem;
      box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
      background: white;
      margin-top: 1.5rem;
    }
    table {
      width: 100%;
      border-collapse: collapse;
    }
    thead th {
      background-color: #4a90e2;
      color: white;
      padding: 1rem;
    }
    tbody tr:hover {
      background-color: #f1f1f1;
    }
    td, th {
      padding: 0.75rem;
      vertical-align: middle;
    }
    .btn-group a {
      margin-right: 0.5rem;
    }
  </style>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body container mt-5">
  <div class="card">
    <div class="card-header bg-primary text-white">
      <h4 class="mb-0">商品管理</h4>
    </div>
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/goodsnew/search.action" method="get">
        <div class="input-group mb-3">
          <input type="text" class="form-control" name="name" placeholder="请输入商品名称" value="${param.name}">
          <button class="btn btn-outline-secondary" type="submit"><i class="fas fa-search"></i> 搜索</button>
          <a href="${pageContext.request.contextPath}/add-goodsnew.action" class="btn btn-success ms-2">
            <i class="fas fa-plus"></i> 添加新商品
          </a>
        </div>
      </form>

      <div class="table-responsive-full">
        <table class="table table-bordered table-striped">
          <thead>
          <tr>
            <th>#</th>
            <th>商品名称</th>
            <th>编号</th>
            <th>类型</th>
            <th>产地</th>
            <th>价格</th>
            <th>操作</th>
          </tr>
          </thead>
          <tbody>
          <c:choose>
            <c:when test="${not empty goodsNewList}">
              <c:forEach items="${goodsNewList}" var="goodsNew" varStatus="status">
                <tr>
                  <td>${status.index + 1}</td>
                  <td>${goodsNew.name}</td>
                  <td>${goodsNew.goodsNo}</td>
                  <td>${goodsNew.goodsType}</td>
                  <td>${goodsNew.productionPlace}</td>
                  <td>${goodsNew.price}</td>
                  <td>
                    <div class="btn-group btn-group-sm">
                      <a href="${pageContext.request.contextPath}/goodsnew/detail.action?id=${goodsNew.id}"
                         class="btn btn-info">
                        <i class="fas fa-info-circle"></i> 详情
                      </a>
                      <a href="${pageContext.request.contextPath}/goodsnew/edit.action?id=${goodsNew.id}"
                         class="btn btn-warning">
                        <i class="fas fa-edit"></i> 编辑
                      </a>
                      <a href="${pageContext.request.contextPath}/goodsnew/delete.action?id=${goodsNew.id}"
                         class="btn btn-danger"
                         onclick="return confirm('确认删除该商品吗？')">
                        <i class="fas fa-trash-alt"></i> 删除
                      </a>
                    </div>
                  </td>
                </tr>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <tr>
                <td colspan="7" class="text-center text-muted">
                  <i class="fas fa-box-open fa-2x mb-2"></i><br/>
                  暂无商品数据
                </td>
              </tr>
            </c:otherwise>
          </c:choose>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
</body>
</html>
