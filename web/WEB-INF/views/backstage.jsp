<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>后台管理</title>
    <%@include file="./common/mall-common.jsp"%>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right bottom, #eef2f3, #d0dde7);
            margin: 0;
            padding: 0;
            color: #333;
            font-size: 16px;
        }
        :root {
            --primary-color: #165DFF;
            --secondary-color: #0FC6C2;
            --text-color: #333;
            --bg-color: #f5f7fa;
            --card-bg: #fff;
            --border-color: #e5e6eb;
            --shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
        }
        /* 英雄区域样式 */
        .hero-section {
            background-color: var(--card-bg);
            border-radius: 0.75rem;
            padding: 3rem;
            margin: 2rem auto;
            max-width: 1200px;
            box-shadow: var(--shadow);
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .hero-section:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
        }

        .hero-section h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1rem;
        }

        .hero-section p {
            font-size: 1.25rem;
            color: #666;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .hero-section {
                padding: 2rem;
                margin: 1rem;
            }

            .hero-section h1 {
                font-size: 2rem;
            }

            .hero-section p {
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
<!-- 导航菜单 -->

<%@include file="./common/nav-menu.jsp"%>
<!-- 英雄区域 -->
<div class="hero-section">
    <h1>欢迎来到后台管理系统</h1>
    <p>请从上方菜单选择操作</p>
</div>
</body>
</html>
