<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/my-order.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/my-cart.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">
    <div class="title">我的订单</div>
    <c:if test="${orderList.list.size()>0}">
        <div class="order-list">
            <c:forEach items="${orderList.list}" var="order">
                <a class="order-item" href="${pageContext.servletContext.contextPath}/order-detail.action?orderId=${order.id}">
                    <div class="top-line">
                        <div class="order-at">订单时间：${order.createAt}</div>
                        <div class="order-price">共消费：${order.totalPrice}元</div>
                    </div>
                    <c:if test="${order.orderItemList.size()==1}">
                        <div class="order-info">购买了${order.orderItemList[0].goods.name}</div>
                    </c:if>
                    <c:if test="${order.orderItemList.size()>1}">
                        <div class="order-info">购买了${order.orderItemList[0].goods.name}等${order.totalCount}件商品</div>
                    </c:if>
                    <div class="order-state order-state-${order.state}">订单状态：${order.state==0?'待支付':(order.state==10?'已发货':'已完成')}</div>
                </a>
            </c:forEach>
            <c:forEach items="${orderList.list}" var="order">
                <div class="top-line">
                    <div class="order-at">订单时间：${order.createAt}</div>
                    <c:if test="${order.state == 0}">
                        <div class="order-countdown" id="countdown-${order.id}"></div>
                        <script>
                            startCountdown("${order.id}", "${order.createAt}");
                        </script>
                    </c:if>
                </div>
            </c:forEach>
        </div>
        <jsp:include page="../common/common-pager.jsp">
            <jsp:param value="${orderList.totalPage }" name="totalPage"/>
        </jsp:include>
    </c:if>
</div>
<%@include file="../common/mall-footer.jsp"%>

</body>
</html>
