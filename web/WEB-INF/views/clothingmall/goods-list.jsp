<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>全部商品</title>
  <%@ include file="../common/mall-common.jsp" %>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/goods-list.css">
</head>
<body>
<%@ include file="../common/mall-header.jsp" %>

<div class="mall-body">
  <div class="area-title">全部商品</div>
  <div class="goods-area container-fluid">
    <div class="row g-4">
      <c:forEach items="${goodsList}" var="goods">
        <div class="col-md-6 col-sm-12 mb-4 d-flex justify-content-center">
          <div class="card h-100 w-100">
            <img src="${pageContext.servletContext.contextPath}${goods.goodsSkuList[0].goodsSkuImgList[0].image}"
                 class="card-img-top" alt="${goods.name}">
            <div class="card-body d-flex flex-column">
              <h5 class="card-title">${goods.name}</h5>
              <p class="card-text">价格：${goods.goodsSkuList[0].currentPrice}</p>
              <p class="card-text">产地：${goods.productionPlace}</p>
              <p class="card-text">店铺：${goods.belongShop.name}</p>
              <a href="${pageContext.servletContext.contextPath}/goods-detail.action?id=${goods.id}" class="btn btn-outline-primary mt-auto">查看详情</a>
            </div>
          </div>
        </div>
      </c:forEach>
    </div>
  </div>
</div>

<%@ include file="../common/mall-footer.jsp" %>
</body>
</html>
