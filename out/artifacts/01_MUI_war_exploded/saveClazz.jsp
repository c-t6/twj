<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String cidStr = request.getParameter("cid");
    Integer cid = null;
    if (cidStr != null && !cidStr.trim().isEmpty()) {
        try {
            cid = Integer.parseInt(cidStr);
        } catch (NumberFormatException e) {
            cid = null;
        }
    }
    String pageTitle = (cid == null) ? "添加班级" : "编辑班级";
%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title><%= pageTitle %></title>
    <link rel="stylesheet" href="css/pintuer.css">
    <link rel="stylesheet" href="css/admin.css">
    <script src="js/jquery.js"></script>
    <script src="js/pintuer.js"></script>
    <base href="${pageContext.request.contextPath}/">
    <script>
        $(function () {
            const cid = <%= (cid == null ? "null" : cid) %>;

            // 如果是编辑模式，加载班级数据
            if (cid !== null) {
                $.get('ClazzServlet', { action: 'getById', cid: cid }, function (data) {
                    if (data && data.cid) {
                        $('#cname').val(data.cname || '');
                        $('#cteacher').val(data.cteacher || '');
                        $('#remark').val(data.remark || '');
                    } else {
                        alert('未找到该班级信息！');
                        history.back();
                    }
                }).fail(function () {
                    alert('加载班级数据失败，请重试。');
                    history.back();
                });
            }

            // 表单提交处理
            $('#btn').click(function () {
                const cname = $('#cname').val().trim();
                const cteacher = $('#cteacher').val().trim();
                const remark = $('#remark').val().trim();

                if (!cname) {
                    alert('请输入班级名称！');
                    return false;
                }

                const params = {
                    cname: cname,
                    cteacher: cteacher,
                    remark: remark
                };

                if (cid !== null) {
                    params.action = 'update';
                    params.cid = cid;
                } else {
                    params.action = 'add';
                }

                $.post('ClazzServlet', params, function (data) {
                    if (data === '1') {
                        alert(cid === null ? '班级添加成功！' : '班级更新成功！');
                        window.location.href = 'listClazz.jsp'; // 跳转回列表页
                    } else {
                        alert(cid === null ? '添加失败，请重试。' : '更新失败，请重试。');
                    }
                }).fail(function () {
                    alert('请求失败，请检查网络或服务器。');
                });

                return false; // 阻止表单默认提交
            });
        });
    </script>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head">
        <strong><span class="icon-pencil-square-o"></span> <%= pageTitle %></strong>
    </div>
    <div class="body-content">
        <form method="post" class="form-x" action="">
            <div class="form-group">
                <div class="label">
                    <label>班级名称：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="cname" id="cname" style="width:30%" />
                </div>
            </div>
            <div class="form-group">
                <div class="label">
                    <label>班主任：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="cteacher" id="cteacher" style="width:30%" />
                </div>
            </div>
            <div class="form-group">
                <div class="label">
                    <label>备注：</label>
                </div>
                <div class="field">
                    <textarea class="input" name="remark" id="remark" style="width:30%; height:80px;"></textarea>
                </div>
            </div>
            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button id="btn" class="button bg-main icon-check-square-o" type="submit"> 提交</button>
                    &nbsp;&nbsp;
                    <a class="button" href="listClazz.jsp">返回列表</a>
                </div>
            </div>
        </form>
    </div>
</div>
</body>
</html>