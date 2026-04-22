<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户详情</title>
    <%@include file="./common/mall-common.jsp"%>
</head>
<body>
<%@ include file="./common/nav-menu.jsp" %>
<div class="mall-body">
    <div class="admin-card">
        <h2><i class="fas fa-user-circle"></i>用户详情</h2>
        <div class="row g-3 mb-4">
            <div class="col-md-6">
                <div class="neumall-editor-form-item">
                    <label class="form-label">头像</label>
                    <div class="mt-2">
                        <img src="${pageContext.request.contextPath}${user.avatar}"
                             class="img-thumbnail" style="max-width: 150px; max-height: 150px; border-radius: 50%;">
                    </div>
                </div>
                <div class="neumall-editor-form-item">
                    <label class="form-label">用户ID</label>
                    <div class="form-control-plaintext">${user.id}</div>
                </div>
                <div class="neumall-editor-form-item">
                    <label class="form-label">用户昵称</label>
                    <div class="form-control-plaintext font-weight-bold">${user.nickname}</div>
                </div>
                <div class="neumall-editor-form-item">
                    <label class="form-label">注册时间</label>
                    <div class="form-control-plaintext">${user.createAt}</div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="neumall-editor-form-item">
                    <label class="form-label">账号</label>
                    <div class="form-control-plaintext">${user.number}</div>
                </div>
                <div class="neumall-editor-form-item">
                    <label class="form-label">邮箱</label>
                    <div class="form-control-plaintext">
                        <a href="mailto:${user.email}" class="text-primary">${user.email}</a>
                    </div>
                </div>
                <div class="neumall-editor-form-item">
                    <label class="form-label">电话</label>
                    <div class="form-control-plaintext">
                        <a href="tel:${user.phone}" class="text-primary">${user.phone}</a>
                    </div>
                </div>
                <div class="neumall-editor-form-item">
                    <label class="form-label">性别</label>
                    <div class="form-control-plaintext">
                        <span class="badge ${user.sex == 1 ? 'badge-info' : 'badge-secondary'}">
                            ${user.sex == 1 ? '男' : '女'}
                        </span>
                    </div>
                </div>
                <div class="neumall-editor-form-item">
                    <label class="form-label">是否是超级管理员</label>
                    <div class="form-control-plaintext">
                        <span class="badge ${user.isSuperAdmin ? 'badge-success' : 'badge-secondary'}">
                            ${user.isSuperAdmin ? '是' : '否'}
                        </span>
                    </div>
                </div>
            </div>
        </div>
        <div class="neumall-editor-form-action-container">
            <a href="${pageContext.servletContext.contextPath}/user/edit.action?id=${user.id}" class="btn btn-warning">
                <i class="fas fa-edit"></i> 编辑用户
            </a>
            <a href="${pageContext.servletContext.contextPath}/user/management.action" class="btn btn-outline-secondary">
                <i class="fas fa-arrow-left"></i> 返回用户管理
            </a>
        </div>
    </div>
</div>
</body>
</html>
