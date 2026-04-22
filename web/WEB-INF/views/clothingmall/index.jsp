<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>服装大卖场</title>
    <%@include file="../common/mall-common.jsp"%>
    <%-- 在 head 中引入样式 --%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/customer-service.css">
    <%-- 在 body 底部引入脚本 --%>
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/customer-service.js"></script>

    <!-- 首页自己的样式和js -->
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/index.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/index.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>

<div class="mall-body">
    <div id="homeBanner" class="carousel slide home-banner">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#homeBanner" data-bs-slide-to="0" class="active"
                    aria-current="true" aria-label="Slide 1"></button>
            <button type="button" data-bs-target="#homeBanner" data-bs-slide-to="1"
                    aria-label="Slide 2"></button>
            <button type="button" data-bs-target="#homeBanner" data-bs-slide-to="2"
                    aria-label="Slide 3"></button>
        </div>
        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const carouselElement = document.getElementById('homeBanner');
                if (carouselElement) {
                    const carousel = new bootstrap.Carousel(carouselElement, {
                        interval: 2000,   // 自动播放，每张图片显示2秒
                        ride: 'carousel', // 页面加载时立即开始播放
                        wrap: true        // 循环播放
                    });
                }
            });
        </script>
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="${pageContext.servletContext.contextPath}/res/imges/img.png"
                     class="home-banner-img">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.servletContext.contextPath}/res/imges/img_1.png"
                     class="d-block w-100  h-100">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.servletContext.contextPath}/res/imges/img_2.png"
                     class="d-block w-100 h-100">
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#homeBanner" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#homeBanner" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>

    <div class="area-title">热门服装店</div>
    <div class="shop-area">
        <c:forEach items="${shopList}" var="shop" begin="0" end="6">
            <a class="shop-item" href="${pageContext.servletContext.contextPath}/showShop.action?id=${shop.id}">
                <img src="${pageContext.servletContext.contextPath}${shop.logo}" class="shop-image" />
                <div class="shop-name">${shop.name}</div>
            </a>
        </c:forEach>
    </div>
    <div class="area-title">新款服装-杨得欣</div>
    <div class="goods-area container-fluid">
        <div class="row g-4">
            <c:forEach items="${goodsList}" var="goods" begin="0" end="6">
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
    <!-- 在 index.jsp 中添加悬浮按钮 -->
    <div id="customer-service-button" title="联系客服">
        <i class="bi bi-chat-dots-fill"></i>
    </div>

    <!-- 客服对话框 -->
    <div id="customer-service-modal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h3>常见问题</h3>
            <ul id="faq-list">
                <!-- 问题会动态插入 -->
            </ul>
            <div id="faq-answer"></div>
        </div>
    </div>

</div>
<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
