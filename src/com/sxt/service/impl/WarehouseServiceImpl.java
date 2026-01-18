package com.sxt.service.impl;

import com.sxt.dao.WarehouseDao;
import com.sxt.dao.impl.WarehouseDaoImpl;
import com.sxt.pojo.Warehouse;
import com.sxt.service.WarehouseService;

import java.util.List;

public class WarehouseServiceImpl implements WarehouseService {

    private WarehouseDao warehouseDao = new WarehouseDaoImpl();

    @Override
    public List<Warehouse> getAllWarehouses() throws Exception {
        return warehouseDao.getAllWarehouses();
    }

    @Override
    public Warehouse getWarehouseById(Integer wid) throws Exception {
        return warehouseDao.getWarehouseById(wid);
    }

    @Override
    public int addWarehouse(Warehouse warehouse) throws Exception {
        return warehouseDao.addWarehouse(warehouse);
    }

    @Override
    public int updateWarehouse(Warehouse warehouse) throws Exception {
        return warehouseDao.updateWarehouse(warehouse);
    }

    @Override
    public int deleteWarehouse(Integer wid) throws Exception {
        return warehouseDao.deleteWarehouse(wid);
    }
}
