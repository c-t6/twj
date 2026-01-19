package com.sxt.dao.impl;

import com.sxt.dao.ClazzDao;
import com.sxt.pojo.Clazz;
import com.sxt.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * 班级操作相关你的实现类
 */
public class ClazzDaoImpl implements ClazzDao {
    @Override
    public List<Clazz> getAll() throws Exception{
        Connection connection = JDBCUtil.getConnection();
        String sql = "select * from clazz";
        PreparedStatement ps = connection.prepareStatement(sql);
        ResultSet resultSet = ps.executeQuery();

        List<Clazz> list = new ArrayList<>();
        while(resultSet.next()){
            int cid = resultSet.getInt("cid");
            String cname = resultSet.getString("cname");
            String cteacher = resultSet.getString("cteacher");
            String remark = resultSet.getString("remark");

            Clazz clazz = new Clazz(cid,cname,cteacher,remark);
            list.add(clazz);

        }

        JDBCUtil.getCloseConn(ps,connection);
        return list;
    }

    @Override
    public int addClazz(Clazz clazz) throws Exception{
        Connection connection = JDBCUtil.getConnection();
        String sql = "insert into clazz values(null,?,?,?)";
        PreparedStatement ps = connection.prepareStatement(sql);

        ps.setString(1, clazz.getCname());
        ps.setString(2, clazz.getCteacher());
        ps.setString(3, clazz.getRemark());

        int i = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps,connection);

        return i;
    }

    @Override
    public List<Clazz> getPage(int offset, int pageSize) throws Exception {
        Connection conn = JDBCUtil.getConnection();
        String sql = "SELECT * FROM clazz LIMIT ?, ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, offset);
        ps.setInt(2, pageSize);

        ResultSet rs = ps.executeQuery();
        List<Clazz> list = new ArrayList<>();
        while (rs.next()) {
            Clazz clazz = new Clazz(
                    rs.getInt("cid"),
                    rs.getString("cname"),
                    rs.getString("cteacher"),
                    rs.getString("remark")
            );
            list.add(clazz);
        }
        JDBCUtil.getCloseConn(ps, conn);
        return list;
    }

    @Override
    public int getTotalCount() throws Exception {
        Connection conn = JDBCUtil.getConnection();
        String sql = "SELECT COUNT(*) FROM clazz";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        int total = 0;
        if (rs.next()) {
            total = rs.getInt(1);
        }
        JDBCUtil.getCloseConn(ps, conn);
        return total;
    }
    @Override
    public Clazz getById(int cid) throws Exception {
        Connection conn = JDBCUtil.getConnection();
        String sql = "SELECT * FROM clazz WHERE cid = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, cid);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return new Clazz(
                    rs.getInt("cid"),
                    rs.getString("cname"),
                    rs.getString("cteacher"),
                    rs.getString("remark")
            );
        }
        JDBCUtil.getCloseConn(ps, conn);
        return null;
    }

    @Override
    public boolean update(Clazz clazz) throws Exception {
        Connection conn = JDBCUtil.getConnection();
        String sql = "UPDATE clazz SET cname=?, cteacher=?, remark=? WHERE cid=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, clazz.getCname());
        ps.setString(2, clazz.getCteacher());
        ps.setString(3, clazz.getRemark());
        ps.setInt(4, clazz.getCid());
        int rows = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, conn);
        return rows > 0;
    }
    @Override
    public boolean delete(int cid) throws Exception {
        Connection conn = JDBCUtil.getConnection();
        String sql = "DELETE FROM clazz WHERE cid = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, cid);
        int rows = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, conn);
        return rows > 0;
    }


}
