<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/edge/login.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/edge/login.js" type="text/javascript"></script>
</head>
<body>
<img src="${pageContext.servletContext.contextPath}/static/images/b_logo.png" class="background-view" />
<div class="login-panel">
    <div class="logo-container">
        <img src="${pageContext.servletContext.contextPath}/static/images/clothingmall-logo.png" class="logo-img" />
    </div>
    <form class="form-container" action="${pageContext.servletContext.contextPath}/edge/login.action" method="post">
        <div class="form-field">
            <div class="field-title">账号</div>
            <input placeholder="请输入您的账号" id="form_login_input_number" type="text"
                   class="field-input form-control" name="number">
        </div>
        <div class="form-field form-field-password">
            <div class="field-title">密码</div>
            <input placeholder="请输入您的密码" id="form_login_input_password" type="password"
                   class="field-input form-control" name="password">
        </div>
        <button type="submit" class="btn btn-primary login-btn">登录</button>
    </form>
    <div class="more-actions-container">
        <a href="${pageContext.servletContext.contextPath}/edge/register.action" type="button" class="btn btn-outline-primary btn-sm register-btn">立即注册</a>
    </div>
    <div class="flex-box"></div>
    <%@include file="../common/mall-footer.jsp"%>
</div>
</body>
</html>
