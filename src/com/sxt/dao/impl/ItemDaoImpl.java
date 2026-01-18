package com.sxt.dao.impl;

import com.sxt.dao.ItemDao;
import com.sxt.pojo.Item;
import com.sxt.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ItemDaoImpl implements ItemDao {

    @Override
    public List<Item> getAllItems() throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select i.*, w.wname from item i left join warehouse w on i.wid = w.wid";
        PreparedStatement ps = connection.prepareStatement(sql);
        ResultSet resultSet = ps.executeQuery();
        List<Item> list = new ArrayList<>();
        while(resultSet.next()){
            int iid = resultSet.getInt("iid");
            String iname = resultSet.getString("iname");
            String icategory = resultSet.getString("icategory");
            String ispec = resultSet.getString("ispec");
            int iquantity = resultSet.getInt("iquantity");
            String iunit = resultSet.getString("iunit");
            double iprice = resultSet.getDouble("iprice");
            int wid = resultSet.getInt("wid");
            String remark = resultSet.getString("remark");
            String wname = resultSet.getString("wname");
            Item item = new Item(iid,iname,icategory,ispec,iquantity,iunit,iprice,wid,remark);
            item.setWname(wname);
            list.add(item);
        }
        JDBCUtil.getCloseConn(ps,connection);
        return list;
    }

    @Override
    public Item getItemById(Integer iid) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select i.*, w.wname from item i left join warehouse w on i.wid = w.wid where i.iid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setInt(1, iid);
        ResultSet resultSet = ps.executeQuery();
        Item item = null;
        if(resultSet.next()){
            String iname = resultSet.getString("iname");
            String icategory = resultSet.getString("icategory");
            String ispec = resultSet.getString("ispec");
            int iquantity = resultSet.getInt("iquantity");
            String iunit = resultSet.getString("iunit");
            double iprice = resultSet.getDouble("iprice");
            int wid = resultSet.getInt("wid");
            String remark = resultSet.getString("remark");
            String wname = resultSet.getString("wname");
            item = new Item(iid,iname,icategory,ispec,iquantity,iunit,iprice,wid,remark);
            item.setWname(wname);
        }
        JDBCUtil.getCloseConn(ps,connection);
        return item;
    }

    @Override
    public List<Item> getItemsByWarehouseId(Integer wid) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "select i.*, w.wname from item i left join warehouse w on i.wid = w.wid where i.wid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setInt(1, wid);
        ResultSet resultSet = ps.executeQuery();
        List<Item> list = new ArrayList<>();
        while(resultSet.next()){
            int iid = resultSet.getInt("iid");
            String iname = resultSet.getString("iname");
            String icategory = resultSet.getString("icategory");
            String ispec = resultSet.getString("ispec");
            int iquantity = resultSet.getInt("iquantity");
            String iunit = resultSet.getString("iunit");
            double iprice = resultSet.getDouble("iprice");
            int warehouseId = resultSet.getInt("wid");
            String remark = resultSet.getString("remark");
            String wname = resultSet.getString("wname");
            Item item = new Item(iid,iname,icategory,ispec,iquantity,iunit,iprice,warehouseId,remark);
            item.setWname(wname);
            list.add(item);
        }
        JDBCUtil.getCloseConn(ps,connection);
        return list;
    }

    @Override
    public int addItem(Item item) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "insert into item(iname,icategory,ispec,iquantity,iunit,iprice,wid,remark) values(?,?,?,?,?,?,?,?)";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setString(1, item.getIname());
        ps.setString(2, item.getIcategory());
        ps.setString(3, item.getIspec());
        ps.setInt(4, item.getIquantity());
        ps.setString(5, item.getIunit());
        ps.setDouble(6, item.getIprice());
        ps.setInt(7, item.getWid());
        ps.setString(8, item.getRemark());
        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps,connection);
        return result;
    }

    @Override
    public int updateItem(Item item) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "update item set iname=?,icategory=?,ispec=?,iquantity=?,iunit=?,iprice=?,wid=?,remark=? where iid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setString(1, item.getIname());
        ps.setString(2, item.getIcategory());
        ps.setString(3, item.getIspec());
        ps.setInt(4, item.getIquantity());
        ps.setString(5, item.getIunit());
        ps.setDouble(6, item.getIprice());
        ps.setInt(7, item.getWid());
        ps.setString(8, item.getRemark());
        ps.setInt(9, item.getIid());
        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps,connection);
        return result;
    }

    @Override
    public int deleteItem(Integer iid) throws Exception {
        Connection connection = JDBCUtil.getConnection();
        String sql = "delete from item where iid=?";
        PreparedStatement ps = connection.prepareStatement(sql);
        ps.setInt(1, iid);
        int result = ps.executeUpdate();
        JDBCUtil.getCloseConn(ps,connection);
        return result;
    }
}
