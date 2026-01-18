package com.sxt.dao.impl;

import com.sxt.dao.UserDao;
import com.sxt.pojo.User;
import com.sxt.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class UserDaoImpl implements UserDao {

    @Override
    public User getUserByUsernameAndPassword(String username, String password) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select * from user where username=? and password=? and status=1";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet resultSet = ps.executeQuery();
        User user = null;
        if(resultSet.next()){
            int uid = resultSet.getInt("uid");
            String realname = resultSet.getString("realname");
            int role = resultSet.getInt("role");
            int status = resultSet.getInt("status");
            Date createTime = resultSet.getTimestamp("create_time");
            user = new User(uid, username, password, realname, role, status, createTime);
        }
        JDBCUtil.getCloseConn(ps, connection);
        return user;
    }

    @Override
    public User getUserById(Integer uid) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select * from user where uid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setInt(1, uid);

        ResultSet resultSet = ps.executeQuery();
        User user = null;
        if(resultSet.next()){
            String username = resultSet.getString("username");
            String password = resultSet.getString("password");
            String realname = resultSet.getString("realname");
            int role = resultSet.getInt("role");
            int status = resultSet.getInt("status");
            Date createTime = resultSet.getTimestamp("create_time");
            user = new User(uid, username, password, realname, role, status, createTime);
        }
        JDBCUtil.getCloseConn(ps, connection);
        return user;
    }

    @Override
    public List<User> getAllUsers() throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select * from user";
        PreparedStatement ps = connection.prepareStatement(sql);

        ResultSet resultSet = ps.executeQuery();
        List<User> users = new ArrayList<>();
        while(resultSet.next()){
            int uid = resultSet.getInt("uid");
            String username = resultSet.getString("username");
            String password = resultSet.getString("password");
            String realname = resultSet.getString("realname");
            int role = resultSet.getInt("role");
            int status = resultSet.getInt("status");
            Date createTime = resultSet.getTimestamp("create_time");
            User user = new User(uid, username, password, realname, role, status, createTime);
            users.add(user);
        }
        JDBCUtil.getCloseConn(ps, connection);
        return users;
    }

    @Override
    public int addUser(User user) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "insert into user(username,password,realname,role,status) values(?,?,?,?,?)";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setString(1, user.getUsername());
        ps.setString(2, user.getPassword());
        ps.setString(3, user.getRealname());
        ps.setInt(4, user.getRole());
        ps.setInt(5, user.getStatus());

        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, connection);
        return result;
    }

    @Override
    public int updateUser(User user) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "update user set password=?,realname=?,role=?,status=? where uid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setString(1, user.getPassword());
        ps.setString(2, user.getRealname());
        ps.setInt(3, user.getRole());
        ps.setInt(4, user.getUid());

        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, connection);
        return result;
    }

    @Override
    public int deleteUser(Integer uid) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "delete from user where uid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setInt(1, uid);

        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, connection);
        return result;
    }
}
