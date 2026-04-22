<%--
  Created by IntelliJ IDEA.
  User: 86138
  Date: 2025/6/17
  Time: 14:14
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/search.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/search.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">
    <div class="goods-area">
        <div class="area-title">搜索结果</div>

        <form action="${pageContext.servletContext.contextPath}/search.action" method="get" class="sort-form">
            <label for="sort">排序方式：</label>
            <select name="sort" id="sort" onchange="this.form.submit()">
                <option value="">默认排序</option>
                <option value="price_asc" ${param.sort == 'price_asc' ? 'selected' : ''}>价格从低到高</option>
                <option value="price_desc" ${param.sort == 'price_desc' ? 'selected' : ''}>价格从高到低</option>
            </select>
            <input type="hidden" name="keyword" value="${keyword}">
        </form>

        <c:if test="${goodsList.list.size() > 0}">
            <c:forEach items="${goodsList.list}" var="goods">
                <a class="goods-item"
                   href="${pageContext.servletContext.contextPath}/goods-detail.action?id=${goods.id}">
                    <img src="${pageContext.servletContext.contextPath}${goods.goodsSkuList[0].goodsSkuImgList[0].image}"
                         class="goods-image"/>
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
        </c:if>

    </div>
</div>
<jsp:include page="../common/common-pager.jsp">
    <jsp:param value="${goodsList.totalPage }" name="totalPage"/>
</jsp:include>
<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
