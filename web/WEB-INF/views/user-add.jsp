<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>新建用户</title>
  <%@include file="./common/mall-common.jsp"%>
</head>
<body>
<%@ include file="./common/nav-menu.jsp" %>
<div class="mall-body">
  <div class="admin-card">
    <h2><i class="fas fa-user-plus"></i>新建用户</h2>
    <div class="neumall-editor-form">
      <form action="${pageContext.servletContext.contextPath}/user/insert.action" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${user.id}">

        <div class="neumall-editor-form-item">
          <label class="form-label">账号</label>
          <input placeholder="请输入您的账号" type="text"
                 class="form-control" name="number" value="${user.number}">
        </div>

        <c:if test="${mode != 'modify'}">
          <div class="neumall-editor-form-item">
            <label class="form-label">密码</label>
            <input placeholder="请输入您的密码" type="password"
                   class="form-control" name="password">
          </div>
          <div class="neumall-editor-form-item">
            <label class="form-label">确认密码</label>
            <input placeholder="请再次输入您的密码" type="password"
                   class="form-control" name="passwordConfirm">
          </div>
        </c:if>

        <div class="neumall-editor-form-item">
          <label class="form-label">电子邮件</label>
          <input type="text" class="form-control" placeholder="请输入电子邮件"
                 value="${user.email}" name="email">
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">昵称</label>
          <input placeholder="请输入您的昵称" type="text"
                 class="form-control" name="nickname" value="${user.nickname}">
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">头像图片</label>
          <input type="file" class="form-control" name="avatar">
          <small class="text-muted">支持 JPG、PNG 格式，大小不超过 2MB</small>
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">电话号码</label>
          <input type="text" class="form-control"
                 placeholder="请输入电话号码" value="${user.phone}" name="phone">
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">性别</label>
          <select class="form-select" name="sex">
            <option value="1" ${user.sex == 1 ? 'selected' : ''}>男</option>
            <option value="0" ${user.sex == 0 ? 'selected' : ''}>女</option>
            <option value="2" ${user.sex == 2 ? 'selected' : ''}>保密</option>
          </select>
        </div>

        <div class="neumall-editor-form-item form-check">
          <input class="form-check-input" type="checkbox"
                 name="isSuperAdmin" ${user.isSuperAdmin ? 'checked' : ''}>
          <label class="form-check-label">
            是否是超级管理员
          </label>
        </div>

        <div class="neumall-editor-form-action-container">
          <button type="submit" class="btn btn-success">
            <i class="fas fa-save"></i> 立即新建用户
          </button>
          <a href="${pageContext.servletContext.contextPath}/user/management.action" class="btn btn-outline-secondary">
            <i class="fas fa-arrow-left"></i> 返回用户管理
          </a>
        </div>
      </form>
    </div>
  </div>
</div>
</body>
</html>
