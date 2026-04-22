<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>NeuMall</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/goods-detail.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/goods-detail.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">
    <div class="base-info-area">
        <div id="homeBanner" class="carousel slide goods-banner">
            <div class="carousel-indicators">
                <c:forEach items="${images}" var="info" begin="0" varStatus="s">
                    <button type="button" data-bs-target="#homeBanner"
                            style="box-shadow: 0 0 10px rgba(0,0,0,0.5);height: 4px !important;border: 1px;"
                            data-bs-slide-to="${s.index}" class="${s.index == 0 ? 'active' : ''}"></button>
                </c:forEach>
            </div>
            <div class="carousel-inner">
                <c:forEach items="${images}" var="item" begin="0" varStatus="i">
                    <div class="carousel-item ${i.index == 0 ? ' active' : ''}">
                        <img src="${pageContext.servletContext.contextPath}${item}" class="goods-banner-img">
                    </div>
                </c:forEach>
            </div>
            <button class="carousel-control carousel-control-prev" type="button" data-bs-target="#homeBanner"
                    data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control carousel-control-next" type="button" data-bs-target="#homeBanner"
                    data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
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
        <div class="base-info">
            <div class="goods-name">${goods.name}---杨得欣</div>
            <div class="goods-property">
                <div class="property-name">商品编号：</div>
                <div class="property-value">${goods.goodsNo}</div>
            </div>
            <div class="goods-property">
                <div class="property-name">商品产地：</div>
                <div class="property-value">${goods.productionPlace}</div>
            </div>
            <div class="goods-property">
                <div class="property-name">来自店铺：</div>
                <a class="property-value">${goods.belongShop.name}</a>
            </div>
            <div class="goods-property">
                <div class="property-name">商品重量：</div>
                <div class="property-value">${selectedGoodsSku.boxWeight}g</div>
            </div>
            <div class="goods-property">
                <div class="property-name">包装尺寸：</div>
                <div class="property-value">${selectedGoodsSku.boxSizeLength}x${selectedGoodsSku.boxSizeWidth}x${selectedGoodsSku.boxSizeHeight}</div>
            </div>
            <div class="sku-box">
                <div class="title">请您选择：</div>
                <div class="sku-list">
                    <c:forEach items="${goods.goodsSkuList}" var="goodsSku">
                        <a class="sku-item ${selectedGoodsSku.id.equals(goodsSku.id)?'sku-item-selected':''} " href="${pageContext.servletContext.contextPath}/goods-detail.action?sku=${goodsSku.id}&id=${goods.id}">${goodsSku.remark}</a>
                    </c:forEach>
                </div>
            </div>
            <div class="price-area">
                <div class="original-price">${selectedGoodsSku.originalPrice}元</div>
                <div class="current-price">${selectedGoodsSku.currentPrice}元</div>
                <div class="actions-area">
                    <a type="button" class="btn btn-outline-primary btn-lg action-btn"
                       href="${pageContext.servletContext.contextPath}/addCart.action?id=${selectedGoodsSku.id}">加入购物车</a>
                    <a type="button" class="btn btn-outline-success btn-lg action-btn"
                       href="${pageContext.servletContext.contextPath}/order-confirm.action?sku=${selectedGoodsSku.id}">立即购买</a>
                </div>
            </div>
            <div class="sku-inventory">
                <div class="property-name">库存：${selectedGoodsSku.inventory}</div>
            </div>
        </div>
    </div>
    <!-- 新增：最近浏览区域 -->
    <div class="recent-view-area">
        <div class="title">最近浏览</div>
        <div class="recent-view-list d-flex flex-wrap justify-content-start">
            <c:forEach items="${sessionScope.viewedGoodsList}" var="item" begin="0" end="4">
                <a class="recent-view-item me-3 mb-3 text-decoration-none text-dark" href="${pageContext.servletContext.contextPath}/goods-detail.action?id=${item.id}">
                    <img src="${pageContext.servletContext.contextPath}${item.goodsSkuList[0].goodsSkuImgList[0].image}" class="recent-view-img img-thumbnail" width="100" height="100"/>
                    <div class="recent-view-name">${item.name}</div>
                </a>
            </c:forEach>
        </div>
    </div>
    <div class="goods-description-area">
        <div class="title">商品详情</div>
        <div class="description-content">
            ${goods.goodsDescription.descriptionContent}
        </div>
    </div>
</div>
</div>
<div class="reviews-section">
    <h3>商品评价</h3>
    <form action="${pageContext.servletContext.contextPath}/submit-review.action" method="post">
        <input type="hidden" name="goodsId" value="${goods.id}" />
        <input type="hidden" name="userId" value="${sessionScope.user.id}" />

        <div class="form-group">
            <label for="rating">评分：</label>
            <select name="rating" id="rating" class="form-control" required>
                <option value="1">1⭐</option>
                <option value="2">2⭐⭐</option>
                <option value="3">3⭐⭐⭐</option>
                <option value="4">4⭐⭐⭐⭐</option>
                <option value="5">5⭐⭐⭐⭐⭐</option>
            </select>
        </div>

        <div class="form-group">
            <label for="comment">评论内容：</label>
            <textarea name="comment" id="comment" class="form-control" rows="4" placeholder="请输入您的评价..."></textarea>
        </div>

        <button type="submit" class="btn btn-primary">提交评价</button>
    </form>
</div>
<c:if test="${not empty reviews.list}">
    <div class="review-list">
        <c:forEach items="${reviews.list}" var="review">
            <div class="review-item">
                <p><strong>用户：${review.userId}</strong></p>
                <p>评分：<c:forEach begin="1" end="${review.rating}">⭐</c:forEach></p>
                <p>评论：${review.comment}</p>
                <p>时间：${review.createAt}</p>
                <!-- 添加删除按钮 -->
                <a href="${pageContext.servletContext.contextPath}/delete-review.action?id=${review.id}&goodsId=${goods.id}"
                   onclick="return confirm('确定要删除这条评论吗？');"
                   class="btn btn-sm btn-outline-danger">删除</a>
            </div>
        </c:forEach>
        <jsp:include page="../common/common-pager.jsp">
            <jsp:param value="${reviews.totalPage }" name="totalPage"/>
        </jsp:include>
    </div>
</c:if>

<%@include file="../common/mall-footer.jsp"%>
</body>
</html>
