package com.sxt.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class JDBCUtil {

    public static Connection getConnection() throws Exception{
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/inventory_db?serverTimezone=Asia/Shanghai";

        Connection connection = DriverManager.getConnection(url,"root","123456");
        return connection;
    }

    public static void getCloseConn(PreparedStatement ps, Connection cn) throws SQLException {
        if(ps != null){
            ps.close();
        }
        if(cn != null){
            cn.close();
        }
    }
}
