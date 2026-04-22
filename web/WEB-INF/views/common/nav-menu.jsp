<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>后台管理系统</title>
  <!-- 引入Bootstrap CSS -->
<%--  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">--%>
<%--  <!-- 引入Bootstrap Icons和Google Fonts -->--%>
<%--  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">--%>
<%--  <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+SC:wght@300;400;500;700&display=swap" rel="stylesheet">--%>
  <style>
    :root {
      --primary-color: #4361ee;
      --secondary-color: #3f37c9;
      --accent-color: #4895ef;
      --dark-color: #2b2d42;
      --light-color: #f8f9fa;
      --success-color: #4cc9f0;
      --danger-color: #f72585;
      --warning-color: #f8961e;
      --info-color: #43aa8b;
    }
    /* 暗色主题 */
    .dark-theme {
      --primary-color: #373F93;
      --secondary-color: #2a2e59;
      --accent-color: #3e6ea8;
      --dark-color: #111;
      --light-color: #222;
      --success-color: #3c8da8;
      --danger-color: #b82c6d;
      --warning-color: #d47e1a;
      --info-color: #2f7cb3;
      --bg-color: #121212;
      --text-color: #f0f0f0;
    }
    body {
      font-family: 'Noto Sans SC', sans-serif;
      margin: 0;
      padding: 0;
      background-color: #f5f7fa;
      color: #333;
    }

    .admin-header {
      background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      position: sticky;
      top: 0;
      z-index: 1030;
      padding: 0 2rem;
    }

    .header-content {
      max-width: 1400px;
      margin: 0 auto;
      display: flex;
      align-items: center;
      justify-content: space-between;
      height: 70px;
    }

    .menu-area {
      display: flex;
      gap: 5px;
      margin-left: 2rem;
    }

    .menu-item {
      display: flex;
      align-items: center;
      padding: 0.75rem 1.25rem;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      transition: all 0.3s ease;
      font-weight: 500;
      font-size: 0.95rem;
    }

    .menu-item:hover {
      background-color: rgba(255, 255, 255, 0.15);
      transform: translateY(-2px);
    }

    .menu-item.active {
      background-color: rgba(255, 255, 255, 0.25);
      font-weight: 600;
    }

    .menu-item i {
      margin-right: 8px;
      font-size: 1.1rem;
    }

    /* 用户区域样式 */
    .user-area {
      display: flex;
      align-items: center;
      position: relative;
    }

    .avatar-img {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      object-fit: cover;
      border: 2px solid rgba(255, 255, 255, 0.3);
      transition: all 0.3s ease;
    }

    .dropdown-toggle {
      display: flex;
      align-items: center;
      color: white;
      cursor: pointer;
      padding: 0.5rem 1rem;
      border-radius: 8px;
      transition: all 0.3s ease;
      background: none;
      border: none;
    }

    .dropdown-toggle:hover {
      background-color: rgba(255, 255, 255, 0.15);
    }

    .badge {
      font-size: 0.7rem;
      padding: 0.25rem 0.5rem;
      margin-left: 0.5rem;
      background-color: var(--danger-color);
      border-radius: 4px;
      color: white;
    }

    .dropdown-menu {
      border: none;
      border-radius: 8px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
      padding: 0.5rem 0;
      min-width: 220px;
    }

    .dropdown-item {
      padding: 0.5rem 1.5rem;
      color: var(--dark-color);
      transition: all 0.2s;
      display: flex;
      align-items: center;
    }

    .dropdown-item:hover {
      background-color: #f8f9fa;
      color: var(--primary-color);
      transform: translateX(5px);
    }

    .dropdown-item i {
      width: 20px;
      margin-right: 10px;
      color: var(--accent-color);
    }

    .dropdown-divider {
      margin: 0.5rem 0;
      border-color: rgba(0, 0, 0, 0.05);
    }

    /* 模态框样式 */
    .modal-content {
      border-radius: 12px;
      overflow: hidden;
      border: none;
    }

    .modal-header {
      background-color: var(--primary-color);
      color: white;
    }

    .btn-danger {
      background-color: var(--danger-color);
      border-color: var(--danger-color);
    }

    /* 内容区域 */
    .admin-container {
      max-width: 1400px;
      margin: 2rem auto;
      padding: 0 2rem;
    }

    /* 响应式设计 */
    @media (max-width: 992px) {
      .menu-area {
        display: none;
      }

      .header-content {
        justify-content: flex-end;
      }
    }
  </style>
</head>
<body>
<div class="admin-header">
  <div class="header-content">
    <!-- 后台管理导航菜单 -->
    <div class="menu-area">
      <a href="${pageContext.servletContext.contextPath}/backstage.action" class="menu-item">
      <i class="bi bi-people"></i> 首页
    </a>
      <a href="${pageContext.servletContext.contextPath}/user/management.action" class="menu-item">
        <i class="bi bi-people"></i> 用户管理
      </a>
      <a href="${pageContext.servletContext.contextPath}/goodsnew/list.action" class="menu-item">
        <i class="bi bi-shop"></i> 商品管理
      </a>
      <a href="${pageContext.servletContext.contextPath}/shop/list.action" class="menu-item">
        <i class="bi bi-shop"></i> 店铺管理
      </a>
    </div>

    <!-- 用户区域 -->
    <c:if test="${not empty sessionScope.loginUser}">
      <div class="user-area">
        <img class="avatar-img" src="${pageContext.request.contextPath}${sessionScope.loginUser.avatar}"/>
        <div class="dropdown">
          <button class="dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
              ${sessionScope.loginUser.nickname}
            <c:if test="${sessionScope.loginUser.isSuperAdmin}">
              <span class="badge bg-danger ms-1">管理员</span>
            </c:if>
          </button>
          <ul class="dropdown-menu dropdown-menu-end">
            <li>
              <hr class="dropdown-divider">
            </li>
            <li>
              <a class="dropdown-item" href="${pageContext.servletContext.contextPath}/password/change-password.action">
                <i class="bi bi-key"></i> 修改密码
              </a>
            </li>
            <li>
              <a class="dropdown-item" href="${pageContext.servletContext.contextPath}/index.action">
                <i class="bi bi-key"></i> 返回商城页面
              </a>
            </li>
            <li>
              <a class="dropdown-item" data-bs-toggle="modal" data-bs-target="#logoutConfirmModal" href="#">
                <i class="bi bi-box-arrow-right"></i> 退出登录
              </a>
            </li>
          </ul>
          <!-- 主题切换按钮 -->
          <div class="theme-toggle">
            <a href="#" id="toggleTheme" class="dropdown-item">
              <i class="bi bi-moon me-2"></i>切换暗色模式
            </a>
          </div>
        </div>
      </div>
    </c:if>
  </div>
</div>
<!-- 退出确认模态框 -->
<div class="modal fade" id="logoutConfirmModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5">退出登录</h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        您确认要退出当前已经登录的用户吗？
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
        <a href="${pageContext.servletContext.contextPath}/edge/logout.action" type="button" class="btn btn-danger logout-btn">退出登录</a>
      </div>
    </div>
  </div>
</div>
<script>
  document.addEventListener("DOMContentLoaded", function () {
    const toggleBtn = document.getElementById('toggleTheme');

    // 初始化主题状态
    const currentTheme = localStorage.getItem('theme') || 'light';
    if (currentTheme === 'dark') {
      document.documentElement.classList.add('dark-theme');
      toggleBtn.innerHTML = '<i class="bi bi-sun me-2"></i>切换明亮模式';
    }

    // 切换主题事件
    toggleBtn.addEventListener('click', function (e) {
      e.preventDefault();
      const isDark = document.documentElement.classList.toggle('dark-theme');

      if (isDark) {
        localStorage.setItem('theme', 'dark');
        toggleBtn.innerHTML = '<i class="bi bi-sun me-2"></i>切换明亮模式';
      } else {
        localStorage.setItem('theme', 'light');
        toggleBtn.innerHTML = '<i class="bi bi-moon me-2"></i>切换暗色模式';
      }
    });
  });
</script>

<%--<!-- 引入Bootstrap JS -->--%>
<%--<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>--%>
</body>
</html>