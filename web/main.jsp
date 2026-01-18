<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer role = (Integer) session.getAttribute("role");
    String realname = (String) session.getAttribute("realname");
%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>仓库库存管理系统 - 首页</title>
    <link rel="stylesheet" href="css/pintuer.css">
    <link rel="stylesheet" href="css/admin.css">
    <style>
        .menu {
            background: white;
            border-right: 1px solid #e7e7e7;
            min-height: calc(100vh - 60px);
        }
        .menu ul {
            padding: 0;
            margin: 0;
        }
        .menu li {
            list-style: none;
        }
        .menu a {
            display: block;
            padding: 15px 20px;
            color: #333;
            border-bottom: 1px solid #f2f2f2;
            transition: all 0.3s;
        }
        .menu a:hover {
            background: #f5f5f5;
            color: #3498db;
        }
        .menu a.active {
            background: #3498db;
            color: white;
        }
        .content {
            padding: 20px;
            background: white;
            min-height: calc(100vh - 60px);
        }
        .welcome {
            text-align: center;
            padding: 50px 0;
        }
        .welcome h1 {
            font-size: 36px;
            color: #333;
            margin-bottom: 20px;
        }
        .welcome p {
            font-size: 18px;
            color: #666;
        }
    </style>
</head>
<body>
<div class="header">
    <div class="container">
        <div class="row">
            <div class="col-sm-6 logo">仓库库存管理系统</div>
            <div class="col-sm-6 user-info">
                <span>欢迎，<%= realname %></span>
                <a href="LoginServlet?action=logout">退出登录</a>
            </div>
        </div>
    </div>
</div>

<div class="container-fluid">
    <div class="row">
        <div class="col-sm-2 menu">
            <ul>
                <li><a href="main.jsp" class="active">首页</a></li>
                <li><a href="listWarehouse.jsp">仓库管理</a></li>
                <li><a href="listItem.jsp">物品管理</a></li>
                <% if (role == 1) { %>
                <li><a href="listUser.jsp">用户管理</a></li>
                <% } %>
            </ul>
        </div>
        <div class="col-sm-10 content">
            <div class="welcome">
                <h1>欢迎使用仓库库存管理系统</h1>
                <p>请从左侧菜单选择您要操作的功能模块</p>
                <p>当前登录用户：<%= realname %></p>
                <% if (role == 1) { %>
                <p>您的权限：超级管理员（拥有所有权限）</p>
                <% } else if (role == 2) { %>
                <p>您的权限：仓库管理员（管理仓库和物品）</p>
                <% } else { %>
                <p>您的权限：普通用户（仅查看权限）</p>
                <% } %>
            </div>
        </div>
    </div>
</div>
</body>
</html>
