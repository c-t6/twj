<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>仓库库存信息管理系统</title>
    <link rel="stylesheet" href="css/pintuer.css">
    <link rel="stylesheet" href="css/admin.css">
    <script src="js/jquery.js"></script>
    <script src="js/pintuer.js"></script>
    <style>
        body {
            background: url(images/bg.jpg) no-repeat center center fixed;
            background-size: cover;
        }
        .main-container {
            max-width: 1200px;
            margin: 50px auto;
            padding: 30px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.3);
        }
        .welcome-title {
            text-align: center;
            font-size: 32px;
            color: #333;
            margin-bottom: 40px;
            font-weight: bold;
        }
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-top: 30px;
        }
        .menu-item {
            padding: 40px;
            text-align: center;
            border: 2px solid #ddd;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .menu-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        .menu-item h3 {
            font-size: 24px;
            margin-bottom: 10px;
        }
        .menu-item p {
            font-size: 14px;
            opacity: 0.9;
        }
        .menu-item.warehouse {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        .menu-item.item {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }
    </style>
</head>
<body>
<div class="main-container">
    <div class="welcome-title">仓库库存信息管理系统</div>
    <div class="menu-grid">
        <div class="menu-item warehouse" onclick="window.location.href='listWarehouse.jsp'">
            <h3>📦 仓库管理</h3>
            <p>查看、添加、修改、删除仓库信息</p>
        </div>
        <div class="menu-item item" onclick="window.location.href='listItem.jsp'">
            <h3>📋 物品管理</h3>
            <p>查看、添加、修改、删除物品信息</p>
        </div>
    </div>
</div>
</body>
</html>
