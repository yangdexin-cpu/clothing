<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/order-detail.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/order-detail.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">
    <div class="title">订单详情 (ID：${orderDetail.id}）</div>
    <div class="top-line">
        <div class="order-date">订单时间：${orderDetail.createAt}</div>
        <div class="order-price">共支付 ${orderDetail.totalPrice} 元</div>
    </div>
    <div class="shipping-address">收货地址：${orderDetail.address}</div>
    <div class="order-state">订单状态：${orderDetail.state==0?'待支付':(orderDetail.state==10?'已发货':'已完成')}</div>
    <div class="items-title">当前订单包含了以下商品：--杨得欣</div>
    <div class="order-item-list">
        <c:forEach items="${orderDetail.orderItemList}" var="orderItem">
            <div class="order-item">
                <img src="${pageContext.servletContext.contextPath}${orderItem.goodsSku.goodsSkuImgList[0].image}" class="goods-image"/>
                <div class="sku-info">
                    <div class="goods-name">${orderItem.goods.name}</div>
                    <div class="sku-remark">${orderItem.goodsSku.remark}</div>
                    <div class="belong-shop">所属店铺：${orderItem.shop.name}</div>
                </div>
                <div class="count">数量：${orderItem.count}</div>
            </div>
        </c:forEach>
    </div>
    <div class="action-line">
        <c:if test="${orderDetail.state == 0}">
            <a type="button" class="btn btn-success" href="${pageContext.servletContext.contextPath}/order-pay.action?orderId=${orderDetail.id}">去支付</a>
        </c:if>
        <!-- 新增的取消订单按钮 -->
        <c:if test="${orderDetail.state == 20}">
            <a type="button" class="btn btn-danger" href="${pageContext.servletContext.contextPath}/cancel-order.action?orderId=${orderDetail.id}">取消订单</a>
        </c:if>
    </div>
</div>
<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
