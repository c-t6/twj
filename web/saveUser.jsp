<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer role = (Integer) session.getAttribute("role");
    String realname = (String) session.getAttribute("realname");
    
    String uidStr = request.getParameter("uid");
    Integer uid = null;
    String username = "", password = "", realnameParam = "";
    Integer roleParam = null;
    Integer statusParam = 1;
%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title><%= uid == null ? "添加" : "修改" %>用户</title>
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
                <li><a href="listWarehouse.jsp">仓库管理</a></li>
                <li><a href="listItem.jsp">物品管理</a></li>
                <% if (role == 1) { %>
                <li><a href="listUser.jsp" class="active">用户管理</a></li>
                <% } %>
            </ul>
        </div>
        <div class="col-sm-10 content">
            <div class="panel admin-panel">
                <div class="panel-head">
                    <strong class="icon-reorder"> <%= uid == null ? "添加" : "修改" %>用户</strong>
                </div>
                <form method="post" class="form-x" id="userForm">
                    <input type="hidden" name="uid" id="uid" value="<%= uid == null ? "" : uid %>">
                    <div class="form-group">
                        <div class="label">
                            <label>用户名：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="username" id="username" value="" data-validate="required:请输入用户名" placeholder="请输入用户名"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>密码：</label>
                        </div>
                        <div class="field">
                            <input type="password" class="input w50" name="password" id="password" value="" data-validate="required:请输入密码" placeholder="请输入密码"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>真实姓名：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="realname" id="realname" value="" data-validate="required:请输入真实姓名" placeholder="请输入真实姓名"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>角色：</label>
                        </div>
                        <div class="field">
                            <select class="input w50" name="role" id="role" data-validate="required:请选择角色">
                                <option value="">请选择角色</option>
                                <option value="1">超级管理员</option>
                                <option value="2">仓库管理员</option>
                                <option value="3">普通用户</option>
                            </select>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>状态：</label>
                        </div>
                        <div class="field">
                            <select class="input w50" name="status" id="status">
                                <option value="1">启用</option>
                                <option value="0">禁用</option>
                            </select>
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
        const uid = $('#uid').val();
        if (uid) {
            loadUser(uid);
        }

        $('#userForm').on('submit', function(e) {
            e.preventDefault();
            saveUser();
        });
    });

    function loadUser(uid) {
        $.ajax({
            url: 'UserServlet',
            type: 'POST',
            data: {
                action: 'getById',
                uid: uid
            },
            dataType: 'json',
            success: function (res) {
                $('#username').val(res.username);
                $('#password').val(res.password);
                $('#realname').val(res.realname);
                $('#role').val(res.role);
                $('#status').val(res.status);
            },
            error: function (xhr, status, error) {
                alert('加载用户信息失败');
            }
        });
    }

    function saveUser() {
        const uid = $('#uid').val();
        const username = $('#username').val();
        const password = $('#password').val();
        const realname = $('#realname').val();
        const role = $('#role').val();
        const status = $('#status').val();

        if (!username || !password || !realname || !role) {
            alert('请填写必填项');
            return;
        }

        const action = uid ? 'update' : 'add';
        const data = {
            action: action,
            username: username,
            password: password,
            realname: realname,
            role: role,
            status: status
        };
        if (uid) data.uid = uid;

        $.ajax({
            url: 'UserServlet',
            type: 'POST',
            data: data,
            success: function (res) {
                if (res === '1') {
                    alert('保存成功');
                    window.location.href = 'listUser.jsp';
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
