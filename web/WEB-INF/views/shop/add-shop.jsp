<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>添加店铺</title>
    <%@include file="../common/mall-common.jsp"%>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Arial', sans-serif;
        }

        body {
            background-color: #f5f7fa;
            padding: 30px;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }

        h2 {
            color: #333;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
            font-size: 24px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 500;
        }

        input[type="text"],
        input[type="time"],
        textarea,
        select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
            transition: border-color 0.3s;
        }

        textarea {
            min-height: 100px;
            resize: vertical;
        }

        input:focus,
        textarea:focus,
        select:focus {
            border-color: #4a90e2;
            outline: none;
            box-shadow: 0 0 0 2px rgba(74, 144, 226, 0.2);
        }

        .form-row {
            display: flex;
            gap: 20px;
        }

        .form-row .form-group {
            flex: 1;
        }

        .submit-btn {
            background-color: #4a90e2;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .submit-btn:hover {
            background-color: #3a7bc8;
        }

        .form-footer {
            margin-top: 30px;
            text-align: right;
            border-top: 1px solid #eee;
            padding-top: 20px;
        }

        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }

            .container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
<%@ include file="../common/nav-menu.jsp" %>
<div class="container">
    <h2>添加店铺信息</h2>
    <form action="${pageContext.request.contextPath}/add-shop-complete.action" method="post">
        <div class="form-group">
            <label for="name">店铺名称</label>
            <input type="text" id="name" name="name" placeholder="请输入店铺名称" required>
        </div>

        <div class="form-group">
            <label for="description">店铺描述</label>
            <textarea id="description" name="description" placeholder="请输入店铺描述"></textarea>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="businessTime">营业时间</label>
                <input type="time" id="businessTime" name="businessTime">
            </div>

            <div class="form-group">
                <label for="phone">联系电话</label>
                <input type="text" id="phone" name="phone" placeholder="请输入联系电话">
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="theme">店铺主题</label>
                <input type="text" id="theme" name="theme" placeholder="请输入店铺主题">
            </div>

            <div class="form-group">
                <label for="ownerUser">店主用户</label>
                <input type="text" id="ownerUser" name="ownerUser" placeholder="请输入店主用户名">
            </div>
        </div>

        <div class="form-group">
            <label for="logo">店铺Logo地址</label>
            <input type="text" id="logo" name="logo" placeholder="请输入Logo图片URL">
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="isSelfSupport">是否自营</label>
                <select id="isSelfSupport" name="isSelfSupport">
                    <option value="true">是</option>
                    <option value="false">否</option>
                </select>
            </div>

            <div class="form-group">
                <label for="checkState">审核状态</label>
                <select id="checkState" name="checkState">
                    <option value="0">待审核</option>
                    <option value="1">通过</option>
                    <option value="2">拒绝</option>
                </select>
            </div>

            <div class="form-group">
                <label for="businessState">营业状态</label>
                <select id="businessState" name="businessState">
                    <option value="0">营业中</option>
                    <option value="1">暂停营业</option>
                    <option value="2">已关闭</option>
                </select>
            </div>
        </div>

        <div class="form-footer">
            <button type="submit" class="submit-btn">提交店铺信息</button>
        </div>
    </form>
</div>
</body>
</html>