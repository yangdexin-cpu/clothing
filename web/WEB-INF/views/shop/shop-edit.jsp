<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>编辑店铺</title>
    <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
    <div class="admin-card">
        <h2><i class="fas fa-store"></i>编辑店铺信息</h2>
        <div class="neumall-editor-form">
            <form action="${pageContext.request.contextPath}/shop/update.action" method="post">
                <input type="hidden" name="id" value="${shop.id}">

                <div class="neumall-editor-form-item">
                    <label class="form-label">店铺名称</label>
                    <input type="text" class="form-control" name="name" value="${shop.name}" required>
                </div>

                <div class="neumall-editor-form-item">
                    <label class="form-label">店铺描述</label>
                    <textarea class="form-control" name="description" rows="3">${shop.description}</textarea>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">营业时间</label>
                            <input type="time" class="form-control" name="businessTime" value="${shop.businessTime}">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">联系电话</label>
                            <input type="text" class="form-control" name="phone" value="${shop.phone}">
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">店铺主题</label>
                            <input type="text" class="form-control" name="theme" value="${shop.theme}">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">店主用户</label>
                            <input type="text" class="form-control" name="ownerUser" value="${shop.ownerUser}">
                        </div>
                    </div>
                </div>

                <div class="neumall-editor-form-item">
                    <label class="form-label">店铺Logo地址</label>
                    <input type="text" class="form-control" name="logo" value="${shop.logo}">
                </div>

                <div class="row">
                    <div class="col-md-4">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">是否自营</label>
                            <select class="form-select" name="isSelfSupport">
                                <option value="true" ${shop.selfSupport ? 'selected' : ''}>是</option>
                                <option value="false" ${!shop.selfSupport ? 'selected' : ''}>否</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">审核状态</label>
                            <select class="form-select" name="checkState">
                                <option value="0" ${shop.checkState == 0 ? 'selected' : ''}>待审核</option>
                                <option value="1" ${shop.checkState == 1 ? 'selected' : ''}>通过</option>
                                <option value="2" ${shop.checkState == 2 ? 'selected' : ''}>拒绝</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">营业状态</label>
                            <select class="form-select" name="businessState">
                                <option value="0" ${shop.businessState == 0 ? 'selected' : ''}>营业中</option>
                                <option value="1" ${shop.businessState == 1 ? 'selected' : ''}>暂停营业</option>
                                <option value="2" ${shop.businessState == 2 ? 'selected' : ''}>已关闭</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="neumall-editor-form-action-container">
                    <button type="submit" class="btn btn-success">
                        <i class="fas fa-save"></i> 保存更改
                    </button>
                    <a href="${pageContext.request.contextPath}/shop/list.action" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left"></i> 取消
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
