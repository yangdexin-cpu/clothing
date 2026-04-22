<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/order-pay.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/order-pay.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">
    <form class="pay-container" action="${pageContext.servletContext.contextPath}/pay-order.action" method="post">
        <div class="tip-line">订单编号：${orderDetail.id}</div>
        <div class="tip-line">订单包含：${orderDetail.totalCount}件商品，共需支付金额：${orderDetail.totalPrice}元</div>
        <img src="${pageContext.servletContext.contextPath}/static/images/pay-code.jpeg" class="pay-code-img"/>
        <input type="hidden" name="orderId" value="${orderDetail.id}"/>
        <button type="submit" class="btn btn-success pay-complete-btn">我已完成支付</button>
    </form>
</div>
<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
