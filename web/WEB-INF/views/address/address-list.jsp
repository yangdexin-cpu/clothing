<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/user-center/shipping-address-manage.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/user-center/shipping-address-manage.js" type="text/javascript"></script>
</head>
<body>
<%@include file="../common/mall-header.jsp"%>
<div class="mall-body">
    <div class="title-line">
        <div class="title">收货地址管理-杨得欣</div>
        <button type="button" class="btn btn-outline-primary neumall-data-add-btn">添加收货地址</button>
    </div>
    <c:if test="${addressList.list.size()==0}">
        <div class="no-data">
            暂无收货地址，快去添加一个吧~
        </div>
    </c:if>
   <c:if test="${addressList.list.size()>0}">
       <div class="shipping-address-list">
           <c:forEach items="${addressList.list}" var="address">
                <div class="shipping-address-item">
                    <div class="address-text">${address.province}${address.city}${address.district}${address.detailAddress}</div>
                    <button type="button" class="btn btn-primary edit-btn" data-province="${address.province}" data-city="${address.city}"
                            data-district="${address.district}" data-detail-address="${address.detailAddress}"
                            data-id="${address.id}">
                        编辑
                    </button>
                    <button type="button" class="btn btn-danger remove-btn"
                            data-id="${address.id}">删除</button>
                </div>
           </c:forEach>
       </div>
       <jsp:include page="../common/common-pager.jsp">
           <jsp:param value="${addressList.totalPage }" name="totalPage"/>
       </jsp:include>
   </c:if>
</div>
<%@include file="../common/mall-footer.jsp"%>
<div class="modal fade" id="neumall-data-delete-confirm-modal" tabindex="-1" style="z-index: 999999">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5">删除</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                您确认要删除该收货地址吗？删除后的数据无法恢复-杨得欣
            </div>
            <form id="neumall-data-delete-confirm-form" class="modal-footer"
                  action="${pageContext.servletContext.contextPath}/address/deleteAddress.action" method="post">
                <input type="hidden" id="neumall-data-delete-input-id" name="id" value="" />
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-danger">确认删除</button>
            </form>
        </div>
    </div>
</div>
<div class="modal fade" id="neumall-data-edit-modal" tabindex="-1" style="z-index: 999999">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5">收货地址信息编辑-杨得欣</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="${pageContext.servletContext.contextPath}/address/addAddress.action" method="post">
                <input id="shipping-address-id" type="hidden" name="id" value="" />
                <div class="modal-body">
                    <div class="mb-3 row">
                        <label for="inputProvince" class="col-sm-2 col-form-label">省份</label>
                        <div class="col-sm-10">
                            <input class="form-control" id="inputProvince" name="province">
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="inputCity" class="col-sm-2 col-form-label">城市</label>
                        <div class="col-sm-10">
                            <input class="form-control" id="inputCity" name="city">
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="inputDistrict" class="col-sm-2 col-form-label">区/县</label>
                        <div class="col-sm-10">
                            <input class="form-control" id="inputDistrict" name="district">
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="inputDetailAddress" class="col-sm-2 col-form-label">详细地址</label>
                        <div class="col-sm-10">
                            <input class="form-control" id="inputDetailAddress" name="detailAddress">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-success">提交</button>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
