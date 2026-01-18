<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>仓库库存管理系统 - 登录</title>
    <link rel="stylesheet" href="css/pintuer.css">
    <link rel="stylesheet" href="css/admin.css">
    <style>
        body {
            background: url(images/bg.jpg) no-repeat center center fixed;
            background-size: cover;
        }
        .login-box {
            width: 420px;
            margin: 120px auto;
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.3);
        }
        .login-title {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 30px;
            color: #333;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-button {
            text-align: center;
            margin-top: 30px;
        }
        .button {
            width: 100%;
            padding: 12px;
            font-size: 16px;
        }
    </style>
</head>
<body>
<div class="login-box">
    <div class="login-title">仓库库存管理系统</div>
    <form method="post" class="form-x" id="loginForm">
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
        <div class="form-button">
            <button class="button bg-main icon-check-square-o" type="submit">登录</button>
        </div>
    </form>
</div>

<script type="text/javascript">
    document.addEventListener('DOMContentLoaded', function() {
        var loginForm = document.getElementById('loginForm');
        var usernameInput = document.getElementById('username');
        var passwordInput = document.getElementById('password');

        loginForm.addEventListener('submit', function(e) {
            e.preventDefault();
            var username = usernameInput.value;
            var password = passwordInput.value;

            if (!username || !password) {
                alert('请输入用户名和密码');
                return;
            }

            var xhr = new XMLHttpRequest();
            xhr.open('POST', 'LoginServlet', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        var res = xhr.responseText;
                        if (res === '1') {
                            window.location.href = 'main.jsp';
                        } else {
                            alert('用户名或密码错误');
                        }
                    } else {
                        alert('登录失败，请重试');
                    }
                }
            };
            xhr.send('action=login&username=' + encodeURIComponent(username) + '&password=' + encodeURIComponent(password));
        });
    });
</script>
</body>
</html>
