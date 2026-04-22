<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
  <title>添加商品</title>
  <%@include file="../common/mall-common.jsp"%>
  <style>
    body { background-color: #f5f7fa; padding: 30px; }
    .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    h2 { margin-bottom: 25px; padding-bottom: 10px; border-bottom: 1px solid #eee; }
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
  <h2>添加商品</h2>
  <form action="${pageContext.request.contextPath}/add-goodsnew-complete.action" method="post">
    <div class="form-group">
      <label for="name">商品名称</label>
      <input type="text" id="name" name="name" placeholder="请输入商品名称" required />
    </div>

    <div class="form-group">
      <label for="goodsNo">商品编号</label>
      <input type="text" id="goodsNo" name="goodsNo" placeholder="例如：G00001" required />
    </div>

    <div class="form-group">
      <label for="goodsType">商品类型</label>
      <input type="text" id="goodsType" name="goodsType" placeholder="例如：T恤" />
    </div>

    <div class="form-group">
      <label for="productionPlace">生产地</label>
      <input type="text" id="productionPlace" name="productionPlace" />
    </div>

    <div class="form-group">
      <label for="price">价格</label>
      <input type="text" id="price" name="price" />
    </div>

    <div class="form-group">
      <label for="remark">备注</label>
      <textarea id="remark" name="remark"></textarea>
    </div>

    <div class="form-footer">
      <button type="submit" class="submit-btn">提交</button>
      <a href="${pageContext.request.contextPath}/goodsnew/list.action" class="btn btn-outline-secondary">取消</a>
    </div>
  </form>
</div>
</body>
</html>
