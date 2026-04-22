<%--
  Created by IntelliJ IDEA.
  User: 29959
  Date: 2025/7/4
  Time: 9:11
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/order-confirm.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/order-confirm.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>

<div class="mall-body">
    <div class="tip-title">请您确认订单信息：</div>
    <div class="cart-item-list">
        <c:forEach items="${cartItemList}" var="cartItem">
            <div class="cart-item">
                <input type="hidden" name="cartItems" value=""/>
                <img class="sku-img" src="${pageContext.servletContext.contextPath}${cartItem.goodsSku.goodsSkuImgList[0].image}"/>
                <div class="cart-info">
                    <div class="goods-name">${cartItem.goods.name}</div>
                    <div class="sku-remark">版本:${cartItem.goodsSku.remark} x ${cartItem.count}</div>
                    <div class="sku-price">${cartItem.goodsSku.currentPrice} x ${cartItem.count} = ${cartItem.goodsSku.currentPrice * cartItem.count}元</div>
                </div>
            </div>
        </c:forEach>
    </div>
    <form action="${pageContext.servletContext.contextPath}/submit-order.action" method="post">
        <div class="full-info">
            <input type="hidden" name="totalCount" value="${goodsCount}"/>
            <input type="hidden" name="totalPrice" value="${totalPrice}"/>
            <input type="hidden" name="skuId" value="${skuId}"/>
            <c:forEach items="${cartItems}" var="item">
                <input type="hidden" name="cartItems" value="${item}"/>
            </c:forEach>
            <input type="hidden" name="fromType" value="buy"/>
            <input type="hidden" name="skuId" value="7e747bb2-9128-4460-8f43-f5cadc5372fc"/>

            <div class="info-line">
                请选择收货地址：
                <select class="form-select shipping-address-select" name="shippingAddress">
                    <c:forEach items="${addressList}" var="address">
                        <option value="${address.id}">
                                ${address.province} ${address.city} ${address.district}${address.detailAddress}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="info-line">共计商品总数：${goodsCount}</div>
            <div class="info-line">总计金额：${totalPrice}元</div>
        </div>
        <div class="actions-area">
            <button type="submit" class="btn btn-success buy-btn">确认下单</button>
        </div>
    </form>
</div>

<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
