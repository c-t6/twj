<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>编辑班级</title>
    <link rel="stylesheet" href="css/pintuer.css">
    <link rel="stylesheet" href="css/admin.css">
    <script src="js/jquery.js"></script>
    <script src="js/pintuer.js"></script>
    <base href="${pageContext.request.contextPath}/">

    <script>
        $(function () {
            // 获取 URL 中的 cid 参数
            const urlParams = new URLSearchParams(window.location.search);
            const cid = urlParams.get('cid');

            if (!cid) {
                alert("缺少班级ID！");
                window.history.back();
                return;
            }

            // 页面加载时获取班级信息
            $.post('ClazzServlet', { action: 'getById', cid: cid }, function (data) {
                if (data && data.cid) {
                    $('#cid').val(data.cid);
                    $('#cname').val(data.cname);
                    $('#cteacher').val(data.cteacher);
                    $('#remark').val(data.remark);
                } else {
                    alert("未找到该班级信息！");
                    window.history.back();
                }
            }, 'json');

            // 提交编辑
            $('#btn').click(function () {
                const cid = $('#cid').val();
                const cname = $('#cname').val();
                const cteacher = $('#cteacher').val();
                const remark = $('#remark').val();

                if (!cname || !cteacher) {
                    alert("班级名称和班主任不能为空！");
                    return false;
                }

                $.post('ClazzServlet', {
                    action: 'update',
                    cid: cid,
                    cname: cname,
                    cteacher: cteacher,
                    remark: remark
                }, function (data) {
                    if (data == 1) {
                        alert("修改成功！");
                        window.location.href = "clazz_list_ajax.jsp"; // 返回列表页
                    } else {
                        alert("修改失败！");
                    }
                });
                return false; // 阻止表单默认提交
            });
        });
    </script>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head"><strong><span class="icon-pencil-square-o"></span> 编辑班级</strong></div>
    <div class="body-content">
        <form method="post" class="form-x" action="">
            <!-- 隐藏字段：班级ID -->
            <input type="hidden" id="cid" name="cid" value="" />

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
                    <textarea class="input" name="remark" id="remark" style="height:80px;"></textarea>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button id="btn" class="button bg-main icon-check-square-o" type="submit"> 保存修改</button>
                </div>
            </div>
        </form>
    </div>
</div>
</body>
</html>