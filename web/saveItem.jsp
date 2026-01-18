<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer role = (Integer) session.getAttribute("role");
    String realname = (String) session.getAttribute("realname");
    
    String iidStr = request.getParameter("iid");
    Integer iid = null;
    String iname = "", icategory = "", ispec = "", iunit = "", remark = "";
    Integer iquantity = 0;
    Double iprice = 0.0;
    Integer wid = null;
%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title><%= iid == null ? "添加" : "修改" %>物品</title>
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
                <li><a href="listItem.jsp" class="active">物品管理</a></li>
                <% if (role == 1) { %>
                <li><a href="listUser.jsp">用户管理</a></li>
                <% } %>
            </ul>
        </div>
        <div class="col-sm-10 content">
            <div class="panel admin-panel">
                <div class="panel-head">
                    <strong class="icon-reorder"> <%= iid == null ? "添加" : "修改" %>物品</strong>
                </div>
                <form method="post" class="form-x" id="itemForm">
                    <input type="hidden" name="iid" id="iid" value="<%= iid == null ? "" : iid %>">
                    <div class="form-group">
                        <div class="label">
                            <label>物品名称：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="iname" id="iname" value="" data-validate="required:请输入物品名称" placeholder="请输入物品名称"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>物品分类：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="icategory" id="icategory" value="" data-validate="required:请输入物品分类" placeholder="请输入物品分类"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>规格型号：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="ispec" id="ispec" value="" placeholder="请输入规格型号"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>库存数量：</label>
                        </div>
                        <div class="field">
                            <input type="number" class="input w50" name="iquantity" id="iquantity" value="" data-validate="required:请输入库存数量" placeholder="请输入库存数量"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>单位：</label>
                        </div>
                        <div class="field">
                            <input type="text" class="input w50" name="iunit" id="iunit" value="" placeholder="请输入单位"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>单价：</label>
                        </div>
                        <div class="field">
                            <input type="number" step="0.01" class="input w50" name="iprice" id="iprice" value="" placeholder="请输入单价"/>
                            <div class="tips"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="label">
                            <label>所属仓库：</label>
                        </div>
                        <div class="field">
                            <select class="input w50" name="wid" id="wid" data-validate="required:请选择仓库">
                                <option value="">请选择仓库</option>
                            </select>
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
        const iid = $('#iid').val();
        loadWarehouses();
        if (iid) {
            loadItem(iid);
        }

        $('#itemForm').on('submit', function(e) {
            e.preventDefault();
            saveItem();
        });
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
                let options = '<option value="">请选择仓库</option>';
                for (let i = 0; i < data.length; i++) {
                    const warehouse = data[i];
                    options += '<option value="' + warehouse.wid + '">' + warehouse.wname + '</option>';
                }
                $('#wid').html(options);
            },
            error: function (xhr, status, error) {
                alert('加载仓库列表失败');
            }
        });
    }

    function loadItem(iid) {
        $.ajax({
            url: 'ItemServlet',
            type: 'POST',
            data: {
                action: 'getById',
                iid: iid
            },
            dataType: 'json',
            success: function (res) {
                $('#iname').val(res.iname);
                $('#icategory').val(res.icategory);
                $('#ispec').val(res.ispec);
                $('#iquantity').val(res.iquantity);
                $('#iunit').val(res.iunit);
                $('#iprice').val(res.iprice);
                $('#wid').val(res.wid);
                $('#remark').val(res.remark);
            },
            error: function (xhr, status, error) {
                alert('加载物品信息失败');
            }
        });
    }

    function saveItem() {
        const iid = $('#iid').val();
        const iname = $('#iname').val();
        const icategory = $('#icategory').val();
        const ispec = $('#ispec').val();
        const iquantity = $('#iquantity').val();
        const iunit = $('#iunit').val();
        const iprice = $('#iprice').val();
        const wid = $('#wid').val();
        const remark = $('#remark').val();

        if (!iname || !icategory || !iquantity || !wid) {
            alert('请填写必填项');
            return;
        }

        const action = iid ? 'update' : 'add';
        const data = {
            action: action,
            iname: iname,
            icategory: icategory,
            ispec: ispec,
            iquantity: iquantity,
            iunit: iunit,
            iprice: iprice,
            wid: wid,
            remark: remark
        };
        if (iid) data.iid = iid;

        $.ajax({
            url: 'ItemServlet',
            type: 'POST',
            data: data,
            success: function (res) {
                if (res === '1') {
                    alert('保存成功');
                    window.location.href = 'listItem.jsp';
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
