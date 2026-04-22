<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>编辑商品</title>
  <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
  <div class="admin-card">
    <h2><i class="fas fa-box"></i>编辑商品信息</h2>
    <div class="neumall-editor-form">
      <form action="${pageContext.request.contextPath}/goodsnew/update.action" method="post">
        <input type="hidden" name="id" value="${goodsNew.id}">

        <div class="row">
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">商品名称</label>
              <input type="text" class="form-control" name="name" value="${goodsNew.name}" required />
            </div>
          </div>
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">商品编号</label>
              <input type="text" class="form-control" name="goodsNo" value="${goodsNew.goodsNo}" required />
            </div>
          </div>
        </div>

        <div class="row">
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">商品类型</label>
              <input type="text" class="form-control" name="goodsType" value="${goodsNew.goodsType}" />
            </div>
          </div>
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">生产地</label>
              <input type="text" class="form-control" name="productionPlace" value="${goodsNew.productionPlace}" />
            </div>
          </div>
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">价格</label>
          <input type="text" class="form-control" name="price" value="${goodsNew.price}" />
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">备注</label>
          <textarea class="form-control" name="remark" rows="3">${goodsNew.remark}</textarea>
        </div>

        <div class="neumall-editor-form-action-container">
          <button type="submit" class="btn btn-success">
            <i class="fas fa-save"></i> 保存更改
          </button>
          <a href="${pageContext.request.contextPath}/goodsnew/list.action" class="btn btn-outline-secondary">
            <i class="fas fa-arrow-left"></i> 取消
          </a>
        </div>
      </form>
    </div>
  </div>
</div>
</body>
</html>
