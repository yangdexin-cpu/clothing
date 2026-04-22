<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Title</title>
  <%@include file="./common/mall-common.jsp"%>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/edge/register.css">
  <script src="${pageContext.servletContext.contextPath}/static/javascript/edge/register.js" type="text/javascript"></script>
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-sm mx-auto" style="max-width: 700px;">
        <div class="card-header bg-success text-white">
            <h4 class="mb-0">新建用户</h4>
        </div>
        <div class="card-body p-4">
            <form action="${pageContext.servletContext.contextPath}/user/insert.action" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${user.id}">

                <!-- 用户账号 -->
                <div class="mb-3">
                    <label for="form_register_input_number" class="form-label">账号</label>
                    <input placeholder="请输入您的账号" id="form_register_input_number" type="text"
                           class="form-control" name="number" value="${user.number}">
                </div>

                <!-- 密码字段（仅新增时显示） -->
                <c:if test="${mode != 'modify'}">
                    <div class="mb-3">
                        <label for="form_register_input_password" class="form-label">密码</label>
                        <input placeholder="请输入您的密码" id="form_register_input_password" type="password"
                               class="form-control" name="password">
                    </div>
                    <div class="mb-3">
                        <label for="form_register_input_password_confirm" class="form-label">确认密码</label>
                        <input placeholder="请再次输入您的密码" id="form_register_input_password_confirm" type="password"
                               class="form-control" name="passwordConfirm">
                    </div>
                </c:if>

                <!-- 邮箱 -->
                <div class="mb-3">
                    <label for="form-item-email" class="form-label">电子邮件</label>
                    <input type="text" class="form-control" id="form-item-email" placeholder="请输入电子邮件"
                           value="${user.email}" name="email">
                </div>

                <!-- 昵称 -->
                <div class="mb-3">
                    <label for="form_register_input_nickname" class="form-label">昵称</label>
                    <input placeholder="请输入您的昵称" id="form_register_input_nickname" type="text"
                           class="form-control" name="nickname" value="${user.nickname}">
                </div>

                <!-- 头像上传 -->
                <div class="mb-3">
                    <label for="form-item-avatar" class="form-label">头像图片</label>
                    <input type="file" class="form-control" id="form-item-avatar"
                           name="avatar">
                    <small class="text-muted">支持 JPG、PNG 格式，大小不超过 2MB</small>
                </div>

                <!-- 电话 -->
                <div class="mb-3">
                    <label for="form_register_input_phone" class="form-label">电话号码</label>
                    <input type="text" class="form-control" id="form_register_input_phone"
                           placeholder="请输入电话号码" value="${user.phone}" name="phone">
                </div>

                <!-- 性别 -->
                <div class="mb-3">
                    <label for="form-item-sex" class="form-label">性别</label>
                    <select class="form-select" id="form-item-sex" name="sex">
                        <option value="1" ${user.sex == 1 ? 'selected' : ''}>男</option>
                        <option value="0" ${user.sex == 0 ? 'selected' : ''}>女</option>
                        <option value="2" ${user.sex == 2 ? 'selected' : ''}>保密</option>
                    </select>
                </div>

                <!-- 是否超级管理员 -->
                <div class="mb-3 form-check">
                    <input class="form-check-input" type="checkbox" id="form-item-is-superadmin"
                           name="isSuperAdmin" ${user.isSuperAdmin ? 'checked' : ''}>
                    <label class="form-check-label" for="form-item-is-superadmin">
                        是否是超级管理员
                    </label>
                </div>

                <!-- 错误提示 -->
                <div class="alert alert-danger d-none" role="alert" id="error-message">
                    请检查输入内容。
                </div>

                <!-- 提交与返回按钮 -->
                <div class="d-flex justify-content-between">
                    <button type="submit" class="btn btn-success">立即新建用户</button>
                    <a href="${pageContext.servletContext.contextPath}/user/management.action" class="btn btn-outline-secondary">返回用户管理</a>
                </div>
            </form>
        </div>
    </div>
</div>

<%@include file="./common/mall-footer.jsp"%>

</body>
</html>
