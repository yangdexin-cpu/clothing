<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/edge/register.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/edge/register.js" type="text/javascript"></script>
</head>
<body>
<img src="${pageContext.servletContext.contextPath}/static/images/b_logo.png" class="background-view"/>
<div class="register-panel">
    <div class="logo-container">
        <img src="${pageContext.servletContext.contextPath}/static/images/clothingmall-logo.png" class="logo-img"/>
    </div>
    <form class="form-container" action="${pageContext.servletContext.contextPath}/edge/register-complete.action" method="post">
        <div class="form-field">
            <div class="field-title">账号</div>
            <input placeholder="请输入您的账号" id="form_register_input_number" type="text"
                   class="field-input form-control" name="number">
        </div>
        <div class="form-field form-field-password">
            <div class="field-title">密码</div>
            <input placeholder="请输入您的密码" id="form_register_input_password" type="password"
                   class="field-input form-control" name="password">
        </div>
        <div class="form-field form-field-password">
            <div class="field-title">确认密码</div>
            <input placeholder="请再次输入您的密码" id="form_register_input_password_confirm" type="password"
                   class="field-input form-control" name="passwordConfirm">
        </div>
        <div class="form-field">
            <div class="field-title">昵称</div>
            <input placeholder="请输入您的昵称" id="form_register_input_nickname" type="text"
                   class="field-input form-control" name="nickname">
        </div>
        <div class="form-field">
            <div class="field-title">性别</div>
            <select class="form-select field-input form_register_input_sex" id="form-item-sex" name="sex">
                <option value="1">男</option>
                <option value="0">女</option>
                <option value="2">保密</option>
            </select>
        </div>
        <div class="err-msg">
        </div>
        <button type="submit" class="btn btn-primary register-btn">立即注册</button>
    </form>
    <div class="more-actions-container">
        <a href="${pageContext.servletContext.contextPath}/edge/login.action" type="button" class="btn btn-outline-success btn-sm login-btn">已有账号？立即登录</a>
    </div>
    <div class="flex-box"></div>
    <%@include file="../common/mall-footer.jsp"%>
</div>
</body>
</html>
