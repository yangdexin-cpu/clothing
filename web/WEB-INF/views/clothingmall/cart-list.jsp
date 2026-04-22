<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/my-cart.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/my-cart.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">

    <form action="${pageContext.servletContext.contextPath}/order-confirm.action">
        <input type="hidden" name="fromType" value="cart">
        <div class="alert alert-success" role="alert">
            成功将商品添加到购物车！
        </div>
        <c:if test="${cartPageInfo.list.size()==0}">
            <div class="no-data">
                快去添加一个商品！
            </div>
        </c:if>
        <c:if test="${cartPageInfo.list.size()>0}">
            <div class="cart-item-list">
                <c:forEach items="${cartPageInfo.list}" var="cart">
                    <div class="cart-item">
                        <input type="checkbox" name="cartItems" value="${cart.id}" class="cart-item-checkbox"/>
                        <img class="sku-img" src="${pageContext.servletContext.contextPath}${cart.goodsSku.goodsSkuImgList[0].image}"/>
                        <div class="cart-info">
                            <div class="goods-name">${cart.goods.name}</div>
                            <div class="sku-remark">${cart.goodsSku.remark} x ${cart.count}</div>
                            <div class="sku-price">${cart.goodsSku.currentPrice} x ${cart.count} = ${cart.goodsSku.currentPrice * cart.count}元</div>
                        </div>
                        <div class="actions-bar">
                            <div class="count-control">
                                <a type="button" class="btn btn-primary btn-sm"
                                   href="${pageContext.servletContext.contextPath}/cart-item-count-modify.action?cartItemId=${cart.id}&count=${cart.count-1}&action=delete">-</a>
                                <div class="count">${cart.count}</div>
                                <a type="button" class="btn btn-primary btn-sm"
                                   href="${pageContext.servletContext.contextPath}/cart-item-count-modify.action?cartItemId=${cart.id}&count=${cart.count+1}">+</a>
                            </div>
                            <a type="button" class="btn btn-outline-danger cart-item-remove-btn btn-sm"
                               href="${pageContext.servletContext.contextPath}/deleteCart.action?id=${cart.id}">删除</a>
                        </div>
                    </div>
                </c:forEach>
                <jsp:include page="../common/common-pager.jsp">
                    <jsp:param value="${cartPageInfo.totalPage }" name="totalPage"/>
                </jsp:include>
            </div>
        </c:if>
        <div class="actions-area">
            <button type="submit" class="btn btn-success buy-btn">立即结账</button>
        </div>
    </form>
</div>
<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
