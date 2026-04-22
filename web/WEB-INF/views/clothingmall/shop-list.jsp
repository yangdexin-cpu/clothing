<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>全部店铺</title>
  <%@ include file="../common/mall-common.jsp" %>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/shop-list.css">
</head>
<body>
<%@ include file="../common/mall-header.jsp" %>

<div class="mall-body">
  <div class="area-title">全部店铺</div>
  <div class="shop-area">
    <c:forEach items="${shopList}" var="shop">
      <a class="shop-item" href="${pageContext.servletContext.contextPath}/showShop.action?id=${shop.id}">
        <img src="${pageContext.servletContext.contextPath}${shop.logo}" class="shop-image"/>
        <div class="shop-name">${shop.name}</div>
      </a>
    </c:forEach>
  </div>
</div>

<%@ include file="../common/mall-footer.jsp" %>
</body>
</html>
