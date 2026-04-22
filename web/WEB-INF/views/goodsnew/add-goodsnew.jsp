<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>添加商品</title>
  <%@include file="../common/mall-common.jsp"%>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
  <div class="admin-card">
    <h2><i class="fas fa-box"></i>添加商品</h2>
    <div class="neumall-editor-form">
      <form action="${pageContext.request.contextPath}/add-goodsnew-complete.action" method="post">
        <div class="row">
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">商品名称</label>
              <input type="text" class="form-control" name="name" placeholder="请输入商品名称" required />
            </div>
          </div>
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">商品编号</label>
              <input type="text" class="form-control" name="goodsNo" placeholder="例如：G00001" required />
            </div>
          </div>
        </div>

        <div class="row">
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">商品类型</label>
              <input type="text" class="form-control" name="goodsType" placeholder="例如：T恤" />
            </div>
          </div>
          <div class="col-md-6">
            <div class="neumall-editor-form-item">
              <label class="form-label">生产地</label>
              <input type="text" class="form-control" name="productionPlace" placeholder="请输入生产地" />
            </div>
          </div>
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">价格</label>
          <input type="text" class="form-control" name="price" placeholder="请输入价格" />
        </div>

        <div class="neumall-editor-form-item">
          <label class="form-label">备注</label>
          <textarea class="form-control" name="remark" rows="3" placeholder="请输入备注信息"></textarea>
        </div>

        <div class="neumall-editor-form-action-container">
          <button type="submit" class="btn btn-success">
            <i class="fas fa-save"></i> 提交
          </button>
          <a href="${pageContext.request.contextPath}/goodsnew/list.action" class="btn btn-outline-secondary">
            <i class="fas fa-arrow-left"></i> 取消
          </a>
        </div>
      </form>
    </div>
  </div>
</div>
</body>
</html>
