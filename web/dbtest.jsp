<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sxt.util.JDBCUtil" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>数据库测试</title>
</head>
<body>
<h1>数据库连接测试</h1>
<%
    try {
        Connection conn = JDBCUtil.getConnection();
        out.println("<p>数据库连接成功！</p>");
        
        String sql = "SELECT uid, username, realname, role, status FROM user WHERE username='admin'";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        
        out.println("<h2>Admin用户信息：</h2>");
        out.println("<table border='1'>");
        out.println("<tr><th>UID</th><th>Username</th><th>Realname</th><th>Role</th><th>Status</th></tr>");
        
        while (rs.next()) {
            out.println("<tr>");
            out.println("<td>" + rs.getInt("uid") + "</td>");
            out.println("<td>" + rs.getString("username") + "</td>");
            out.println("<td>" + rs.getString("realname") + "</td>");
            out.println("<td>" + rs.getInt("role") + "</td>");
            out.println("<td>" + rs.getInt("status") + "</td>");
            out.println("</tr>");
        }
        out.println("</table>");
        
        JDBCUtil.getCloseConn(ps, conn);
        
    } catch (Exception e) {
        out.println("<p style='color:red;'>错误：" + e.getMessage() + "</p>");
        e.printStackTrace();
    }
%>
</body>
</html>
