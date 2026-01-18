package com.sxt.dao.impl;

import com.sxt.dao.WarehouseDao;
import com.sxt.pojo.Warehouse;
import com.sxt.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class WarehouseDaoImpl implements WarehouseDao {

    @Override
    public List<Warehouse> getAllWarehouses() throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select * from warehouse";
        PreparedStatement ps = connection.prepareStatement(sql);

        ResultSet resultSet = ps.executeQuery();
        List<Warehouse> list = new ArrayList<>();
        while(resultSet.next()){
            int wid = resultSet.getInt("wid");
            String wname = resultSet.getString("wname");
            String waddress = resultSet.getString("waddress");
            String wmanager = resultSet.getString("wmanager");
            String wphone = resultSet.getString("wphone");
            String remark = resultSet.getString("remark");
            Warehouse warehouse = new Warehouse(wid, wname, waddress, wmanager, wphone, remark);
            list.add(warehouse);
        }
        JDBCUtil.getCloseConn(ps, connection);
        return list;
    }

    @Override
    public Warehouse getWarehouseById(Integer wid) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select * from warehouse where wid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setInt(1, wid);

        ResultSet resultSet = ps.executeQuery();
        Warehouse warehouse = null;
        if(resultSet.next()){
            String wname = resultSet.getString("wname");
            String waddress = resultSet.getString("waddress");
            String wmanager = resultSet.getString("wmanager");
            String wphone = resultSet.getString("wphone");
            String remark = resultSet.getString("remark");
            warehouse = new Warehouse(wid, wname, waddress, wmanager, wphone, remark);
        }
        JDBCUtil.getCloseConn(ps, connection);
        return warehouse;
    }

    @Override
    public int addWarehouse(Warehouse warehouse) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "insert into warehouse(wname,waddress,wmanager,wphone,remark) values(?,?,?,?,?)";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setString(1, warehouse.getWname());
        ps.setString(2, warehouse.getWaddress());
        ps.setString(3, warehouse.getWmanager());
        ps.setString(4, warehouse.getWphone());
        ps.setString(5, warehouse.getRemark());

        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, connection);
        return result;
    }

    @Override
    public int updateWarehouse(Warehouse warehouse) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "update warehouse set wname=?,waddress=?,wmanager=?,wphone=?,remark=? where wid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setString(1, warehouse.getWname());
        ps.setString(2, warehouse.getWaddress());
        ps.setString(3, warehouse.getWmanager());
        ps.setString(4, warehouse.getWphone());
        ps.setString(5, warehouse.getRemark());
        ps.setInt(6, warehouse.getWid());

        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, connection);
        return result;
    }

    @Override
    public int deleteWarehouse(Integer wid) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "delete from warehouse where wid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setInt(1, wid);

        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps, connection);
        return result;
    }
}
