<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>商品详情</title>
  <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
  <div class="admin-card">
    <h2><i class="fas fa-box"></i>商品详情</h2>
    <div class="row g-4 mb-4">
      <div class="col-md-6">
        <div class="neumall-editor-form-item">
          <label class="form-label"><i class="fas fa-tag me-1"></i> 名称</label>
          <div class="form-control-plaintext font-weight-bold">${goodsNew.name}</div>
        </div>
        <div class="neumall-editor-form-item">
          <label class="form-label"><i class="fas fa-barcode me-1"></i> 编号</label>
          <div class="form-control-plaintext">${goodsNew.goodsNo}</div>
        </div>
        <div class="neumall-editor-form-item">
          <label class="form-label"><i class="fas fa-tags me-1"></i> 类型</label>
          <div class="form-control-plaintext">${goodsNew.goodsType}</div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="neumall-editor-form-item">
          <label class="form-label"><i class="fas fa-map-marker-alt me-1"></i> 产地</label>
          <div class="form-control-plaintext">${goodsNew.productionPlace}</div>
        </div>
        <div class="neumall-editor-form-item">
          <label class="form-label"><i class="fas fa-yen-sign me-1"></i> 价格</label>
          <div class="form-control-plaintext text-primary font-weight-bold">${goodsNew.price}</div>
        </div>
        <div class="neumall-editor-form-item">
          <label class="form-label"><i class="fas fa-align-left me-1"></i> 备注</label>
          <div class="form-control-plaintext">${goodsNew.remark}</div>
        </div>
      </div>
    </div>
    <div class="neumall-editor-form-action-container">
      <a href="${pageContext.request.contextPath}/goodsnew/edit.action?id=${goodsNew.id}" class="btn btn-warning">
        <i class="fas fa-edit"></i> 编辑商品
      </a>
      <a href="${pageContext.request.contextPath}/goodsnew/list.action" class="btn btn-outline-secondary">
        <i class="fas fa-arrow-left"></i> 返回列表
      </a>
    </div>
  </div>
</div>
</body>
</html>
