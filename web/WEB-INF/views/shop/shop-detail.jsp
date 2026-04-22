<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>店铺详情</title>
    <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>

<div class="mall-body">
    <div class="admin-card">
        <h2><i class="fas fa-store"></i>店铺详情</h2>
        <div class="row g-4 mb-4">
            <div class="col-md-4 text-center">
                <div class="neumall-editor-form-item">
                    <img src="${pageContext.request.contextPath}${shop.logo}"
                         onerror="this.src='${pageContext.request.contextPath}/static/images/default-store.png'"
                         class="img-thumbnail" style="max-width: 150px; max-height: 150px; border-radius: 12px; border: 4px solid #e5e7eb;">
                </div>
                <h5 class="mt-3 mb-0 font-weight-bold">${shop.name}</h5>
                <p class="text-muted">ID: ${shop.id}</p>
            </div>
            <div class="col-md-8">
                <div class="row g-3">
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label"><i class="fas fa-id-card me-1"></i> 主题</label>
                            <div class="form-control-plaintext">${shop.theme}</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label"><i class="fas fa-phone me-1"></i> 电话</label>
                            <div class="form-control-plaintext">
                                <a href="tel:${shop.phone}" class="text-primary">${shop.phone}</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label"><i class="fas fa-clock me-1"></i> 营业时间</label>
                            <div class="form-control-plaintext">${shop.businessTime}</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label"><i class="fas fa-calendar-alt me-1"></i> 创建时间</label>
                            <div class="form-control-plaintext">${shop.createAt}</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label"><i class="fas fa-user-tie me-1"></i> 店主账号</label>
                            <div class="form-control-plaintext">${shop.ownerUser}</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label"><i class="fas fa-building me-1"></i> 是否自营</label>
                            <div class="form-control-plaintext">
                                <span class="badge ${shop.selfSupport ? 'badge-success' : 'badge-secondary'}">
                                    ${shop.selfSupport ? '是' : '否'}
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="neumall-editor-form-item">
                            <label class="form-label"><i class="fas fa-align-left me-1"></i> 描述</label>
                            <div class="form-control-plaintext">${shop.description}</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="neumall-editor-form-action-container">
            <a href="${pageContext.request.contextPath}/shop/edit.action?id=${shop.id}" class="btn btn-warning">
                <i class="fas fa-edit"></i> 编辑店铺
            </a>
            <a href="${pageContext.request.contextPath}/shop/list.action" class="btn btn-outline-secondary">
                <i class="fas fa-arrow-left"></i> 返回店铺列表
            </a>
        </div>
    </div>
</div>
</body>
</html>
