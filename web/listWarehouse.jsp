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
    <title>仓库管理</title>
    <link rel="stylesheet" href="css/pintuer.css">
    <link rel="stylesheet" href="css/admin.css">
    <script src="js/jquery.js"></script>
    <script src="js/pintuer.js"></script>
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
                <li><a href="main.jsp">首页</a></li>
                <li><a href="listWarehouse.jsp" class="active">仓库管理</a></li>
                <li><a href="listItem.jsp">物品管理</a></li>
                <% if (role == 1) { %>
                <li><a href="listUser.jsp">用户管理</a></li>
                <% } %>
            </ul>
        </div>
        <div class="col-sm-10 content">
            <div class="panel admin-panel">
                <div class="panel-head">
                    <strong class="icon-reorder"> 仓库列表</strong>
                    <% if (role < 3) { %>
                    <a href="saveWarehouse.jsp" class="button bg-main icon-plus pull-right"> 添加仓库</a>
                    <% } %>
                </div>
                <table class="table table-hover text-center" id="warehouseTable">
                    <thead>
                    <tr>
                        <th width="100" style="text-align:left; padding-left:20px;">ID</th>
                        <th width="15%">仓库名称</th>
                        <th width="20%">仓库地址</th>
                        <th width="10%">管理员</th>
                        <th width="15%">联系电话</th>
                        <th>备注</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    $(function () {
        loadWarehouses();
    });

    function loadWarehouses() {
        $.ajax({
            url: 'WarehouseServlet',
            type: 'POST',
            data: {
                action: 'list'
            },
            dataType: 'json',
            success: function (res) {
                const data = res.data || [];
                let tbodyHtml = '';
                if (data.length === 0) {
                    tbodyHtml = '<tr><td colspan="7">暂无仓库数据</td></tr>';
                } else {
                    for (let i = 0; i < data.length; i++) {
                        const warehouse = data[i];
                        tbodyHtml += '<tr>' +
                            '<td style="text-align:left; padding-left:20px;">' + (i+1) + '</td>' +
                            '<td>' + warehouse.wname + '</td>' +
                            '<td>' + warehouse.waddress + '</td>' +
                            '<td>' + warehouse.wmanager + '</td>' +
                            '<td>' + warehouse.wphone + '</td>' +
                            '<td>' + warehouse.remark + '</td>' +
                            '<td>' +
                            '<div class="button-group">';
                        
                        <% if (role < 3) { %>
                        tbodyHtml += '<a class="button border-main" href="saveWarehouse.jsp?wid=' + warehouse.wid + '">' +
                            '<span class="icon-edit"></span> 修改' +
                            '</a>' +
                            '<a class="button border-red" href="javascript:void(0)" onclick="del(' + warehouse.wid + ')">' +
                            '<span class="icon-trash-o"></span> 删除' +
                            '</a>';
                        <% } else { %>
                        tbodyHtml += '<span class="text-gray">无权限操作</span>';
                        <% } %>
                        
                        tbodyHtml += '</div>' +
                            '</td>' +
                            '</tr>';
                    }
                }
                $('#warehouseTable tbody').html(tbodyHtml);
            },
            error: function (xhr, status, error) {
                alert('请求失败，请检查网络或服务器');
            }
        });
    }

    function del(wid) {
        if (confirm("确定要删除仓库 ID=" + wid + " 吗？")) {
            window.location.href = "WarehouseServlet?action=delete&wid=" + wid;
        }
    }
</script>
</body>
</html>
