<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>Title</title>
  <%@include file="../common/mall-common.jsp"%>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/shop-index.css">
  <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/shop-index.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">
  <img src="${pageContext.servletContext.contextPath}${shop.logo}" class="shop-logo" />
  <div class="shop-info">
    <div class="shop-title">欢迎来到${shop.name}!-杨得欣</div>
    <div class="type-group-list">
      <div class="type-group-item">
        <div class="group-name">全部</div>
        <div class="type-list">
          <a class="type-item type-item-selected-${selectedType.equals('')}"
             href="${pageContext.servletContext.contextPath}/showShop.action?id=${shop.id}">
            <div class="type-name">全部分类</div>
          </a>
        </div>
      </div>
      <c:forEach items="${goodsTypeGroupList}" var="goodsTypeGroup">
        <div class="type-group-item">
          <div class="group-name">${goodsTypeGroup.name}</div>
          <div class="type-list">
            <c:forEach items="${goodsTypeGroup.goodsTypeList}" var="goodsType">
              <a class="type-item type-item-selected-${selectedType.equals(goodsType.id)}"
                 href="${pageContext.servletContext.contextPath}/showShop.action?id=${shop.id}&typeId=${goodsType.id}">
                <div class="type-name">${goodsType.name}</div>
              </a>
            </c:forEach>
          </div>
        </div>
      </c:forEach>
    </div>
  </div>

  <div class="goods-area">
    <c:forEach items="${goodsList.list}" var="goods">
      <a class="goods-item" href="${pageContext.servletContext.contextPath}/goods-detail.action?id=${goods.id}">
        <img src="${pageContext.servletContext.contextPath}${goods.goodsSkuList[0].goodsSkuImgList[0].image}"
             class="goods-image" />
        <div class="goods-info">
          <div class="goods-title-line">
            <div class="goods-name">${goods.name}</div>
            <div class="goods-price">${goods.goodsSkuList[0].currentPrice}元</div>
          </div>
          <div class="goods-place">产地：${goods.productionPlace}</div>
          <div class="belong-shop">所属店铺：${goods.belongShop.name}</div>
        </div>
      </a>
    </c:forEach>
  </div>
</div>
<jsp:include page="../common/common-pager.jsp">
  <jsp:param value="${goodsList.totalPage }" name="totalPage"/>
</jsp:include>
<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
