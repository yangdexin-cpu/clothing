<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>商品详情</title>
  <%@include file="../common/mall-common.jsp"%>
  <style>
    .detail-card {
      border-radius: 10px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
      border: none;
    }
    .detail-item {
      margin-bottom: 1rem;
      padding: 0.8rem;
      background-color: #f8f9fa;
      border-radius: 8px;
    }
    .detail-label {
      font-weight: bold;
      min-width: 100px;
      display: inline-block;
    }
    .back-btn {
      border-radius: 30px;
      transition: all 0.3s ease;
    }
    .back-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }
  </style>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body container mt-5">
  <div class="card detail-card">
    <div class="card-header bg-primary text-white">
      <h4 class="mb-0">商品详情</h4>
    </div>
    <div class="card-body p-4">
      <div class="row g-3">
        <div class="col-md-6">
          <div class="detail-item">
            <span class="detail-label">名称:</span>
            <span class="detail-value">${goodsNew.name}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">编号:</span>
            <span class="detail-value">${goodsNew.goodsNo}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">类型:</span>
            <span class="detail-value">${goodsNew.goodsType}</span>
          </div>
        </div>
        <div class="col-md-6">
          <div class="detail-item">
            <span class="detail-label">产地:</span>
            <span class="detail-value">${goodsNew.productionPlace}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">价格:</span>
            <span class="detail-value">${goodsNew.price}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">备注:</span>
            <span class="detail-value">${goodsNew.remark}</span>
          </div>
        </div>
      </div>
      <div class="mt-4">
        <a href="${pageContext.request.contextPath}/goodsnew/list.action" class="btn btn-outline-secondary back-btn">
          <i class="fas fa-arrow-left me-1"></i> 返回列表
        </a>
      </div>
    </div>
  </div>
</div>
</body>
</html>
