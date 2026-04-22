<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>添加店铺</title>
    <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
    <div class="admin-card">
        <h2><i class="fas fa-store"></i>添加店铺信息</h2>
        <div class="neumall-editor-form">
            <form action="${pageContext.request.contextPath}/add-shop-complete.action" method="post">

                <div class="neumall-editor-form-item">
                    <label class="form-label">店铺名称</label>
                    <input type="text" class="form-control" name="name" placeholder="请输入店铺名称" required>
                </div>

                <div class="neumall-editor-form-item">
                    <label class="form-label">店铺描述</label>
                    <textarea class="form-control" name="description" placeholder="请输入店铺描述" rows="3"></textarea>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">营业时间</label>
                            <input type="time" class="form-control" name="businessTime">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">联系电话</label>
                            <input type="text" class="form-control" name="phone" placeholder="请输入联系电话">
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">店铺主题</label>
                            <input type="text" class="form-control" name="theme" placeholder="请输入店铺主题">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">店主用户</label>
                            <input type="text" class="form-control" name="ownerUser" placeholder="请输入店主用户名">
                        </div>
                    </div>
                </div>

                <div class="neumall-editor-form-item">
                    <label class="form-label">店铺Logo地址</label>
                    <input type="text" class="form-control" name="logo" placeholder="请输入Logo图片URL">
                </div>

                <div class="row">
                    <div class="col-md-4">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">是否自营</label>
                            <select class="form-select" name="isSelfSupport">
                                <option value="true">是</option>
                                <option value="false">否</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">审核状态</label>
                            <select class="form-select" name="checkState">
                                <option value="0">待审核</option>
                                <option value="1">通过</option>
                                <option value="2">拒绝</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="neumall-editor-form-item">
                            <label class="form-label">营业状态</label>
                            <select class="form-select" name="businessState">
                                <option value="0">营业中</option>
                                <option value="1">暂停营业</option>
                                <option value="2">已关闭</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="neumall-editor-form-action-container">
                    <button type="submit" class="btn btn-success">
                        <i class="fas fa-save"></i> 提交店铺信息
                    </button>
                    <a href="${pageContext.request.contextPath}/shop/list.action" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left"></i> 返回店铺列表
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
