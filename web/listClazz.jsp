<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>班级列表 - AJAX 分页</title>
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
            background-color: #007bff;
            color: white;
            border-color: #007bff;
        }
        .pagelist .disabled {
            color: #aaa;
            pointer-events: none;
        }
    </style>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head"><strong class="icon-reorder"> 班级列表</strong></div>
    <table class="table table-hover text-center" id="clazzTable">
        <thead>
        <tr>
            <th width="100" style="text-align:left; padding-left:20px;">ID</th>
            <th width="10%">班级名称</th>
            <th>班主任</th>
            <th>备注</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <!-- 动态填充 -->
        </tbody>
    </table>
    <div class="pagelist" id="pagination">
        <!-- 分页控件将由 JS 动态生成 -->
    </div>
</div>

<script type="text/javascript">
    // 初始加载第一页
    $(function () {
        loadPage(1);

        // 事件委托：监听所有带 data-page 的分页链接
        $('#pagination').on('click', 'a[data-page]', function (e) {
            e.preventDefault();
            const page = parseInt($(this).attr('data-page'), 10);
            if (!isNaN(page)) {
                console.log("【点击分页】跳转到第", page, "页");
                loadPage(page);
            }
        });
    });

    // 加载指定页码的数据
    function loadPage(pageNum) {
        console.log("【开始加载】页码 =", pageNum);

        $.ajax({
            url: 'ClazzServlet',
            type: 'POST',
            data: {
                action: 'list',
                pageNum: pageNum
            },
            dataType: 'json',
            success: function (res) {
                console.log("【成功返回】数据 =", res);
                if (res.error) {
                    alert(res.error);
                    return;
                }

                const totalPage = res.totalPage || 1;
                const data = res.data || [];

                // 渲染表格数据
                let tbodyHtml = '';
                if (data.length === 0) {
                    tbodyHtml = '<tr><td colspan="5">暂无班级数据</td></tr>';
                } else {
                    for (let i = 0; i < data.length; i++) {
                        const item = data[i];
                        tbodyHtml += '<tr>' +
                            '<td style="text-align:left; padding-left:20px;">' + (i+1) + '</td>' +
                            '<td>' + item.cname + '</td>' +
                            '<td>' + item.cteacher + '</td>' +
                            '<td>' + item.remark + '</td>' +
                            '<td>' +
                            '<div class="button-group">' +
                            '<a class="button border-main" href="saveClazz.jsp?cid=' + item.cid + '">' +
                            '<span class="icon-edit"></span> 修改' +
                            '</a>' +
                            '<a class="button border-red" href="javascript:void(0)" onclick="del(' + item.cid + ')">' +
                            '<span class="icon-trash-o"></span> 删除' +
                            '</a>' +
                            '</div>' +
                            '</td>' +
                            '</tr>';
                    }
                }
                $('#clazzTable tbody').html(tbodyHtml);

                // 关键修复：使用传入的 pageNum 渲染分页，而不是 res.pageNum
                renderPagination(pageNum, totalPage);
            },
            error: function (xhr, status, error) {
                console.error("【AJAX 错误】", xhr.status, error);
                alert('请求失败，请检查网络或服务器');
            }
        });
    }

    // 渲染分页控件
    function renderPagination(pageNum, totalPage) {
        let html = '';

        // 上一页
        if (pageNum > 1) {
            html += '<a href="#" data-page="' + (pageNum - 1) + '">上一页</a>';
        } else {
            html += `<span class="disabled">上一页</span>`;
        }

        // 下一页 & 尾页
        if (pageNum < totalPage) {
            html += '<a href="#" data-page="' + (pageNum + 1) + '">下一页</a>';
            html += '<a href="#" data-page="' + totalPage + '">尾页</a>';
        } else {
            html += `<span class="disabled">下一页</span>`;
            html += `<span class="disabled">尾页</span>`;
        }

        $('#pagination').html(html);
    }

    // 删除班级
    function del(cid) {
        if (confirm("确定要删除班级 ID=" + cid + " 吗？")) {
            window.location.href = "ClazzServlet?action=delete&cid=" + cid;
        }
    }
</script>
</body>
</html>