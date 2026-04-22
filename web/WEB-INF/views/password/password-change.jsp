<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>修改密码</title>
  <%@include file="../common/mall-common.jsp"%>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/edge/register.css">
  <script src="${pageContext.servletContext.contextPath}/static/javascript/edge/register.js" type="text/javascript"></script>
</head>
<body>
<img src="${pageContext.servletContext.contextPath}/static/images/b_logo.png" class="background-view" />
<div class="register-panel">
  <div class="logo-container">
    <img src="${pageContext.servletContext.contextPath}/static/images/clothingmall-logo.png" class="logo-img"/>
  </div>
  <form class="form-container" action="${pageContext.servletContext.contextPath}/password/update-password.action" method="post">
    <div class="form-field form-field-password">
      <div class="field-title">原密码</div>
      <input placeholder="请输入原密码" type="password" class="field-input form-control" name="oldPassword">
    </div>
    <div class="form-field form-field-password">
      <div class="field-title">新密码</div>
      <input placeholder="请输入新密码" type="password" class="field-input form-control" name="newPassword">
    </div>
    <div class="form-field form-field-password">
      <div class="field-title">确认新密码</div>
      <input placeholder="请再次输入新密码" type="password" class="field-input form-control" name="passwordConfirm">
    </div>
    <button type="submit" class="btn btn-primary register-btn">提交修改</button>
  </form>
  <div class="more-actions-container">
    <a href="${pageContext.servletContext.contextPath}/index.action" class="btn btn-outline-success btn-sm login-btn">返回页面</a>
  </div>
  <div class="flex-box"></div>
  <%@include file="../common/mall-footer.jsp"%>
</div>
</body>
</html>
