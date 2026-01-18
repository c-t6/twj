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
    <title>物品管理</title>
    <link rel="stylesheet" href="css/pintuer.css">
    <link rel="stylesheet" href="css/admin.css">
    <script src="js/jquery.js"></script>
    <script src="js/pintuer.js"></script>
    <style>
        .pagelist {
            margin-top: 15px;
        }
        .pagelist a, .pagelist span {
            display: inline-block;
            padding: 5px 10px;
            margin: 0 3px;
            border: 1px solid #ddd;
            text-decoration: none;
            color: #333;
        }
        .pagelist .current {
            background-color: #3498db;
            color: white;
            border-color: #3498db;
        }
        .pagelist .disabled {
            color: #aaa;
            pointer-events: none;
        }
        .button-group {
            display: flex;
            gap: 5px;
        }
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
                <li><a href="listWarehouse.jsp">仓库管理</a></li>
                <li><a href="listItem.jsp" class="active">物品管理</a></li>
                <% if (role == 1) { %>
                <li><a href="listUser.jsp">用户管理</a></li>
                <% } %>
            </ul>
        </div>
        <div class="col-sm-10 content">
            <div class="panel admin-panel">
                <div class="panel-head">
                    <strong class="icon-reorder"> 物品列表</strong>
                    <% if (role < 3) { %>
                    <a href="saveItem.jsp" class="button bg-main icon-plus pull-right"> 添加物品</a>
                    <% } %>
                </div>
                <table class="table table-hover text-center" id="itemTable">
                    <thead>
                    <tr>
                        <th width="100" style="text-align:left; padding-left:20px;">ID</th>
                        <th width="15%">物品名称</th>
                        <th width="10%">分类</th>
                        <th width="10%">规格</th>
                        <th width="10%">数量</th>
                        <th width="8%">单位</th>
                        <th width="10%">单价</th>
                        <th width="15%">所属仓库</th>
                        <th>备注</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
                <div class="pagelist" id="pagination">
                </div>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    $(function () {
        loadPage(1);

        $('#pagination').on('click', 'a[data-page]', function (e) {
            e.preventDefault();
            const page = parseInt($(this).attr('data-page'), 10);
            if (!isNaN(page)) {
                loadPage(page);
            }
        });
    });

    function loadPage(pageNum) {
        $.ajax({
            url: 'ItemServlet',
            type: 'POST',
            data: {
                action: 'list',
                pageNum: pageNum
            },
            dataType: 'json',
            success: function (res) {
                const totalPage = res.totalPage || 1;
                const data = res.data || [];
                alert(data.length);
                let tbodyHtml = '';
                if (data.length === 0) {
                    tbodyHtml = '<tr><td colspan="10">暂无物品数据</td></tr>';
                } else {
                    for (let i = 0; i < data.length; i++) {
                        const item = data[i];
                        tbodyHtml += '<tr>' +
                            '<td style="text-align:left; padding-left:20px;">' + (i+1) + '</td>' +
                            '<td>' + item.iname + '</td>' +
                            '<td>' + item.icategory + '</td>' +
                            '<td>' + item.ispec + '</td>' +
                            '<td>' + item.iquantity + '</td>' +
                            '<td>' + item.iunit + '</td>' +
                            '<td>' + item.iprice + '</td>' +
                            '<td>' + item.wname + '</td>' +
                            '<td>' + item.remark + '</td>' +
                            '<td>' +
                            '<div class="button-group">';
                        
                        <% if (role < 3) { %>
                        tbodyHtml += '<a class="button border-main" href="saveItem.jsp?iid=' + item.iid + '">' +
                            '<span class="icon-edit"></span> 修改' +
                            '</a>' +
                            '<a class="button border-red" href="javascript:void(0)" onclick="del(' + item.iid + ')">' +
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
                $('#itemTable tbody').html(tbodyHtml);
                renderPagination(pageNum, totalPage);
            },
            error: function (xhr, status, error) {
                alert('请求失败，请检查网络或服务器');
            }
        });
    }

    function renderPagination(pageNum, totalPage) {
        let html = '';
        if (pageNum > 1) {
            html += '<a href="#" data-page="' + (pageNum - 1) + '">上一页</a>';
        } else {
            html += '<span class="disabled">上一页</span>';
        }
        if (pageNum < totalPage) {
            html += '<a href="#" data-page="' + (pageNum + 1) + '">下一页</a>';
            html += '<a href="#" data-page="' + totalPage + '">尾页</a>';
        } else {
            html += '<span class="disabled">下一页</span>';
            html += '<span class="disabled">尾页</span>';
        }
        $('#pagination').html(html);
    }

    function del(iid) {
        if (confirm("确定要删除物品 ID=" + iid + " 吗？")) {
            window.location.href = "ItemServlet?action=delete&iid=" + iid;
        }
    }
</script>
</body>
</html>
