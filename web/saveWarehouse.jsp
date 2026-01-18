<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer role = (Integer) session.getAttribute("role");
    String realname = (String) session.getAttribute("realname");
    
    String widStr = request.getParameter("wid");
    Integer wid = null;
    String wname = "", waddress = "", wmanager = "", wphone = "", remark = "";
    
    if (widStr != null && !widStr.trim().isEmpty()) {
        wid = Integer.parseInt(widStr);
    }
%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title><%= wid == null ? "添加" : "修改" %>仓库</title>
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
                    <strong class="icon-reorder"> <%= wid == null ? "添加" : "修改" %>仓库</strong>
                </div>
                <form method="post" class="form-x" id="warehouseForm">
                    <input type="hidden" name="wid" id="wid" value="<%= wid == null ? "" : wid %>">
                    <div class="form-group">
                        <div class="label">
                            <label>仓库名称：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="wname" id="wname" value="" data-validate="required:请输入仓库名称" placeholder="请输入仓库名称"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>仓库地址：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="waddress" id="waddress" value="" data-validate="required:请输入仓库地址" placeholder="请输入仓库地址"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>仓库管理员：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="wmanager" id="wmanager" value="" data-validate="required:请输入仓库管理员" placeholder="请输入仓库管理员"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>联系电话：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="wphone" id="wphone" value="" placeholder="请输入联系电话"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>备注：</label>
                        </div>
                        <div class="field">
                            <textarea class="input w50" name="remark" id="remark" rows="4" placeholder="请输入备注"></textarea>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-button">
                        <button class="button bg-main" type="submit">保存</button>
                        <button class="button bg-yellow" type="button" onclick="history.back()">返回</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    $(function () {
        const wid = $('#wid').val();
        if (wid) {
            loadWarehouse(wid);
        }

        $('#warehouseForm').on('submit', function(e) {
            e.preventDefault();
            saveWarehouse();
        });
    });

    function loadWarehouse(wid) {
        $.ajax({
            url: 'WarehouseServlet',
            type: 'POST',
            data: {
                action: 'getById',
                wid: wid
            },
            dataType: 'json',
            success: function (res) {
                $('#wname').val(res.wname);
                $('#waddress').val(res.waddress);
                $('#wmanager').val(res.wmanager);
                $('#wphone').val(res.wphone);
                $('#remark').val(res.remark);
            },
            error: function (xhr, status, error) {
                alert('加载仓库信息失败');
            }
        });
    }

    function saveWarehouse() {
        const wid = $('#wid').val();
        const wname = $('#wname').val();
        const waddress = $('#waddress').val();
        const wmanager = $('#wmanager').val();
        const wphone = $('#wphone').val();
        const remark = $('#remark').val();

        if (!wname || !waddress || !wmanager) {
            alert('请填写必填项');
            return;
        }

        const action = wid ? 'update' : 'add';
        const data = {
            action: action,
            wname: wname,
            waddress: waddress,
            wmanager: wmanager,
            wphone: wphone,
            remark: remark
        };
        if (wid) data.wid = wid;

        $.ajax({
            url: 'WarehouseServlet',
            type: 'POST',
            data: data,
            success: function (res) {
                if (res === '1') {
                    alert('保存成功');
                    window.location.href = 'listWarehouse.jsp';
                } else {
                    alert('保存失败');
                }
            },
            error: function (xhr, status, error) {
                alert('保存失败，请重试');
            }
        });
    }
</script>
</body>
</html>
