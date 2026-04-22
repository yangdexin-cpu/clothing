<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>取消订单</title>
  <script>
    window.onload = function () {
      let orderId = "${orderId}";

      setTimeout(function () {
        window.location.href = "${pageContext.servletContext.contextPath}/order-cancel.action?orderId=" + orderId;
      }, 2000); // 2秒后跳转
    };
  </script>
</head>
<body>
<div style="text-align:center; font-size:24px; margin-top:100px;">
  正在退款中，请稍等...
</div>
</body>
</html>
