<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>编辑商品</title>
  <%@include file="../common/mall-common.jsp"%>
  <%@ include file="../common/nav-menu.jsp" %>
  <style>
    body { background-color: #f5f7fa; padding: 30px; }
    .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    .form-group { margin-bottom: 1rem; }
    label { font-weight: 500; display: block; margin-bottom: 5px; }
    input[type="text"], textarea, select {
      width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px;
    }
    .form-footer {
      margin-top: 20px;
      text-align: right;
    }
    .submit-btn {
      background-color: #4a90e2;
      color: white;
      padding: 10px 20px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
    .submit-btn:hover { background-color: #3a7bc8; }
  </style>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="container">
  <h2>编辑商品信息</h2>
  <form action="${pageContext.request.contextPath}/goodsnew/update.action" method="post">
    <input type="hidden" name="id" value="${goodsNew.id}">

    <div class="form-group">
      <label for="name">商品名称</label>
      <input type="text" id="name" name="name" value="${goodsNew.name}" required />
    </div>

    <div class="form-group">
      <label for="goodsNo">商品编号</label>
      <input type="text" id="goodsNo" name="goodsNo" value="${goodsNew.goodsNo}" required />
    </div>

    <div class="form-group">
      <label for="goodsType">商品类型</label>
      <input type="text" id="goodsType" name="goodsType" value="${goodsNew.goodsType}" />
    </div>

    <div class="form-group">
      <label for="productionPlace">生产地</label>
      <input type="text" id="productionPlace" name="productionPlace" value="${goodsNew.productionPlace}" />
    </div>

    <div class="form-group">
      <label for="price">价格</label>
      <input type="text" id="price" name="price" value="${goodsNew.price}" />
    </div>

    <div class="form-group">
      <label for="remark">备注</label>
      <textarea id="remark" name="remark">${goodsNew.remark}</textarea>
    </div>

    <div class="form-footer">
      <button type="submit" class="submit-btn">保存更改</button>
      <a href="${pageContext.request.contextPath}/goodsnew/list.action" class="btn btn-outline-secondary">取消</a>
    </div>
  </form>
</div>
</body>
</html>
