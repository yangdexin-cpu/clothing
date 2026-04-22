<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>店铺详情</title>

    <%@include file="../common/mall-common.jsp"%>
    <style>
        .shop-detail-card {
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            border: none;
        }
        .shop-detail-header {
            background: linear-gradient(135deg, #17a2b8, #2c3e50);
            padding: 1.5rem;
        }
        .shop-logo {
            width: 120px;
            height: 120px;
            border-radius: 10px;
            object-fit: cover;
            border: 4px solid white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 15px;
        }
        .detail-item {
            margin-bottom: 1rem;
            padding: 0.8rem;
            background-color: #f8f9fa;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        .detail-item:hover {
            background-color: #e9ecef;
            transform: translateX(5px);
        }
        .detail-label {
            font-weight: 600;
            color: #495057;
            min-width: 100px;
            display: inline-block;
        }
        .detail-value {
            color: #212529;
        }
        .back-btn {
            transition: all 0.3s ease;
            border-radius: 30px;
            padding: 8px 20px;
            font-weight: 500;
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
    <div class="card shop-detail-card">
        <div class="card-header shop-detail-header text-white">
            <div class="d-flex justify-content-between align-items-center">
                <h4 class="mb-0"><i class="fas fa-store me-2"></i>店铺详情</h4>
                <a href="${pageContext.request.contextPath}/shop/list.action" class="btn btn-light back-btn">
                    <i class="fas fa-arrow-left me-1"></i>返回店铺列表
                </a>
            </div>
        </div>
        <div class="card-body p-4">
            <div class="row g-4">
                <div class="col-md-4 text-center">
                    <!-- 店铺Logo -->
                    <img src="${pageContext.request.contextPath}${shop.logo}"
                         onerror="this.src='${pageContext.request.contextPath}/static/images/default-store.png'"
                         class="shop-logo" alt="店铺Logo">
                    <h5 class="mt-3 mb-0">${shop.name}</h5>
                    <p class="text-muted">ID: ${shop.id}</p>
                </div>
                <div class="col-md-8">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="detail-item">
                                <span class="detail-label"><i class="fas fa-id-card me-2"></i>主题:</span>
                                <span class="detail-value">${shop.theme}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label"><i class="fas fa-phone me-2"></i>电话:</span>
                                <span class="detail-value">${shop.phone}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label"><i class="fas fa-clock me-2"></i>营业时间:</span>
                                <span class="detail-value">${shop.businessTime}</span>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="detail-item">
                                <span class="detail-label"><i class="fas fa-calendar-alt me-2"></i>创建时间:</span>
                                <span class="detail-value">${shop.createAt}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label"><i class="fas fa-user-tie me-2"></i>店主账号:</span>
                                <span class="detail-value">${shop.ownerUser}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label"><i class="fas fa-building me-2"></i>是否自营:</span>
                                <span class="detail-value">${shop.selfSupport ? '是' : '否'}</span>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="detail-item">
                                <span class="detail-label"><i class="fas fa-align-left me-2"></i>描述:</span>
                                <span class="detail-value">${shop.description}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Font Awesome 图标库 -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</body>
</html>
