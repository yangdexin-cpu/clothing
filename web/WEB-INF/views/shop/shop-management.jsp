<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>店铺管理</title>
    <%@include file="../common/mall-common.jsp"%>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #6366f1;
            --primary-light: #a5b4fc;
            --secondary-color: #4b5563;
            --success-color: #10b981;
            --danger-color: #ef4444;
            --warning-color: #f59e0b;
            --info-color: #3b82f6;
            --light-color: #f9fafb;
            --dark-color: #1f2937;
            --border-color: #e5e7eb;
            --card-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        body {
            background-color: #f3f4f6;
            font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            color: var(--dark-color);
        }

        .mall-body {
            padding: 2rem;
            max-width: 1600px;
            margin: 0 auto;
        }

        .shop-management {
            background: white;
            border-radius: 1rem;
            box-shadow: var(--card-shadow);
            padding: 2.5rem;
            transition: var(--transition);
            border: 1px solid rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            background-color: rgba(255, 255, 255, 0.9);
        }

        .shop-management:hover {
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        .shop-management h2 {
            color: var(--dark-color);
            margin-bottom: 1.75rem;
            font-weight: 600;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            font-size: 1.75rem;
            position: relative;
        }

        .shop-management h2 i {
            color: var(--primary-color);
            margin-right: 1rem;
            font-size: 1.75rem;
            background: rgba(99, 102, 241, 0.1);
            padding: 0.75rem;
            border-radius: 0.75rem;
        }

        .shop-management h2:after {
            content: '';
            position: absolute;
            bottom: -1px;
            left: 0;
            width: 100px;
            height: 3px;
            background: linear-gradient(90deg, var(--primary-color), var(--info-color));
            border-radius: 3px;
        }

        .shop-search-bar {
            margin-bottom: 2.5rem;
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .shop-search-bar .form-control {
            flex: 1;
            min-width: 300px;
            border-radius: 0.75rem;
            border: 1px solid var(--border-color);
            padding: 0.75rem 1.25rem;
            transition: var(--transition);
            font-size: 1rem;
            background-color: var(--light-color);
        }

        .shop-search-bar .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.2);
            outline: none;
            background-color: white;
        }

        .btn {
            border-radius: 0.75rem;
            font-weight: 500;
            padding: 0.75rem 1.5rem;
            transition: var(--transition);
            font-size: 1rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: none;
            cursor: pointer;
        }

        .btn i {
            margin-right: 0.5rem;
        }

        .btn-outline-secondary {
            background-color: transparent;
            border: 1px solid var(--secondary-color);
            color: var(--secondary-color);
        }

        .btn-outline-secondary:hover {
            background-color: var(--secondary-color);
            color: white;
            transform: translateY(-2px);
        }

        .btn-success {
            background-color: var(--success-color);
            color: white;
            box-shadow: 0 4px 6px -1px rgba(16, 185, 129, 0.3), 0 2px 4px -1px rgba(16, 185, 129, 0.1);
        }

        .btn-success:hover {
            background-color: #0d9f6e;
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(16, 185, 129, 0.3), 0 4px 6px -2px rgba(16, 185, 129, 0.1);
        }

        .table-responsive-full {
            overflow-x: auto;
            border-radius: 0.75rem;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            background: white;
            margin-top: 1.5rem;
        }

        #shopTable {
            width: 100%;
            margin-bottom: 1rem;
            color: var(--dark-color);
            border-collapse: separate;
            border-spacing: 0;
            font-size: 0.95rem;
            min-width: 1000px;
        }

        #shopTable thead th {
            background: linear-gradient(135deg, var(--primary-color), var(--info-color));
            color: white;
            font-weight: 500;
            padding: 1.25rem;
            border: none;
            vertical-align: middle;
            position: sticky;
            top: 0;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-size: 0.85rem;
        }

        #shopTable thead th:first-child {
            border-top-left-radius: 0.75rem;
        }

        #shopTable thead th:last-child {
            border-top-right-radius: 0.75rem;
        }

        #shopTable thead th i {
            margin-right: 0.5rem;
        }

        #shopTable tbody tr {
            transition: var(--transition);
        }

        #shopTable tbody tr:hover {
            background-color: rgba(99, 102, 241, 0.05);
            transform: translateX(5px);
        }

        #shopTable tbody td {
            padding: 1.25rem;
            vertical-align: middle;
            border-top: 1px solid var(--border-color);
            font-weight: 400;
        }

        #shopTable tbody tr:first-child td {
            border-top: none;
        }

        #shopTable tbody tr:nth-child(even) {
            background-color: var(--light-color);
        }

        .btn-group-sm .btn {
            padding: 0.5rem 0.75rem;
            font-size: 0.85rem;
            border-radius: 0.5rem;
            margin: 0 0.25rem;
            box-shadow: none;
        }

        .btn-info {
            background-color: var(--info-color);
            color: white;
        }

        .btn-info:hover {
            background-color: #2563eb;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(59, 130, 246, 0.3), 0 2px 4px -1px rgba(59, 130, 246, 0.1);
        }

        .btn-warning {
            background-color: var(--warning-color);
            color: white;
        }

        .btn-warning:hover {
            background-color: #d97706;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(245, 158, 11, 0.3), 0 2px 4px -1px rgba(245, 158, 11, 0.1);
        }

        .btn-danger {
            background-color: var(--danger-color);
            color: white;
        }

        .btn-danger:hover {
            background-color: #dc2626;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(239, 68, 68, 0.3), 0 2px 4px -1px rgba(239, 68, 68, 0.1);
        }

        .badge {
            padding: 0.5em 0.75em;
            font-weight: 500;
            border-radius: 0.5rem;
            font-size: 0.85rem;
            display: inline-block;
            line-height: 1;
        }

        .badge-success {
            background-color: var(--success-color);
            color: white;
        }

        .badge-secondary {
            background-color: var(--secondary-color);
            color: white;
        }

        .font-weight-bold {
            font-weight: 600;
        }

        .text-primary {
            color: var(--primary-color) !important;
            transition: var(--transition);
            text-decoration: none;
        }

        .text-primary:hover {
            color: var(--info-color) !important;
            text-decoration: underline;
        }

        /* 动画效果 */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .shop-management {
            animation: fadeIn 0.6s ease-out forwards;
        }

        #shopTable tbody tr {
            opacity: 0;
            animation: fadeIn 0.4s ease-out forwards;
        }

        #shopTable tbody tr:nth-child(1) { animation-delay: 0.1s; }
        #shopTable tbody tr:nth-child(2) { animation-delay: 0.2s; }
        #shopTable tbody tr:nth-child(3) { animation-delay: 0.3s; }
        #shopTable tbody tr:nth-child(4) { animation-delay: 0.4s; }
        #shopTable tbody tr:nth-child(5) { animation-delay: 0.5s; }
        #shopTable tbody tr:nth-child(n+6) { animation-delay: 0.6s; }

        /* 响应式调整 */
        @media (max-width: 992px) {
            .mall-body {
                padding: 1.5rem;
            }

            .shop-management {
                padding: 2rem;
            }
        }

        @media (max-width: 768px) {
            .mall-body {
                padding: 1rem;
            }

            .shop-management {
                padding: 1.5rem;
            }

            .shop-search-bar {
                flex-direction: column;
                gap: 1rem;
            }

            .shop-search-bar .form-control,
            .shop-search-bar .btn {
                width: 100%;
            }

            #shopTable thead th,
            #shopTable tbody td {
                padding: 1rem;
            }
        }

        /* 加载状态 */
        .loading-placeholder {
            display: none;
            height: 100px;
            background: linear-gradient(90deg, #f3f4f6 25%, #e5e7eb 50%, #f3f4f6 75%);
            background-size: 200% 100%;
            animation: loading 1.5s infinite;
            border-radius: 0.5rem;
            margin: 0.5rem 0;
        }

        @keyframes loading {
            0% { background-position: 200% 0; }
            100% { background-position: -200% 0; }
        }

        /* 空状态 */
        .empty-state {
            text-align: center;
            padding: 3rem;
            color: var(--secondary-color);
        }

        .empty-state i {
            font-size: 3rem;
            color: var(--primary-light);
            margin-bottom: 1rem;
        }

        .empty-state h3 {
            font-weight: 500;
            margin-bottom: 0.5rem;
        }

        .empty-state p {
            margin-bottom: 1.5rem;
            color: var(--secondary-color);
        }
    </style>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="mall-body">
    <div class="shop-management">
        <h2><i class="fas fa-store"></i>店铺管理</h2>
        <form action="${pageContext.servletContext.contextPath}/shop/search.action" method="get">
            <div class="shop-search-bar">
                <input type="text" name="name" class="form-control" placeholder="请输入店铺名称" value="${param.name}" />
                <button class="btn btn-outline-secondary" type="submit"><i class="fas fa-search"></i>查询</button>
                <a href="${pageContext.servletContext.contextPath}/add-shop.action" class="btn btn-success"><i class="fas fa-store-alt"></i>添加新店铺</a>
            </div>
        </form>

        <div class="table-responsive-full">
            <table id="shopTable" class="table table-striped table-bordered table-hover table-sm">
                <thead class="table-dark">
                <tr>
                    <th>#</th>
                    <th><i class="fas fa-store"></i>店铺名称</th>
                    <th><i class="fas fa-calendar-alt"></i>创建时间</th>
                    <th><i class="fas fa-phone"></i>联系电话</th>
                    <th><i class="fas fa-user-shield"></i>是否自营</th>
                    <th><i class="fas fa-cog"></i>操作</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${not empty shopList}">
                        <c:forEach items="${shopList}" var="shop" varStatus="status">
                            <tr>
                                <td>${status.index + 1}</td>
                                <td class="font-weight-bold">${shop.name}</td>
                                <td>${shop.createAt}</td>
                                <td><a href="tel:${shop.phone}" class="text-primary">${shop.phone}</a></td>
                                <td>
                                    <span class="badge ${shop.selfSupport ? 'badge-success' : 'badge-secondary'}">
                                            ${shop.selfSupport ? '是' : '否'}
                                    </span>
                                </td>
                                <td>
                                    <div class="btn-group btn-group-sm" role="group">
                                        <a href="${pageContext.servletContext.contextPath}/shop/detail.action?id=${shop.id}"
                                           class="btn btn-info" title="详情" data-toggle="tooltip">
                                            <i class="fas fa-info-circle"></i>
                                        </a>
                                        <a href="${pageContext.servletContext.contextPath}/shop/edit.action?id=${shop.id}"
                                           class="btn btn-warning" title="编辑" data-toggle="tooltip">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <a href="${pageContext.servletContext.contextPath}/shop/delete.action?id=${shop.id}"
                                           class="btn btn-danger"
                                           onclick="return confirm('确认要删除【${shop.name}】店铺吗？此操作不可恢复！')"
                                           title="删除" data-toggle="tooltip">
                                            <i class="fas fa-trash-alt"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="6">
                                <div class="empty-state">
                                    <i class="fas fa-store-slash"></i>
                                    <h3>暂无店铺数据</h3>
                                    <p>当前没有可显示的店铺信息，点击"添加新店铺"按钮创建一个</p>
                                    <a href="${pageContext.servletContext.contextPath}/add-shop.action" class="btn btn-success"><i class="fas fa-store-alt"></i>添加新店铺</a>
                                </div>
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 工具提示初始化
    document.addEventListener('DOMContentLoaded', function() {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-toggle="tooltip"]'));
        tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
</script>
</body>
</html>