
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>注册成功</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/edge/register-complete.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/edge/register-complete.js" type="text/javascript"></script>
</head>
<body>
<img src="${pageContext.servletContext.contextPath}/static/images/login-background.png" class="background-view"/>
<div class="register-complete-panel">
    <div class="logo-container">
        <img src="${pageContext.servletContext.contextPath}/static/images/logo.png" class="logo-img"/>
    </div>
    <div class="success-info-container">
        <i class="bi bi-bookmark-check-fill success-icon"></i>
        <div class="success-title">您的账号已经注册成功！</div>
    </div>
    <div class="more-actions-container">
        <a href="${pageContext.servletContext.contextPath}/edge/login.action" type="button" class="btn btn-outline-success btn-sm login-btn">立即去登录</a>
    </div>
    </div>
    <div class="flex-box"></div>
    <%@include file="../common/mall-footer.jsp"%>
</div>
</body>
</html>
