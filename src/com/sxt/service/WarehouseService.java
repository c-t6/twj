package com.sxt.service;

import com.sxt.pojo.Warehouse;
import java.util.List;

public interface WarehouseService {
    List<Warehouse> getAllWarehouses() throws Exception;
    Warehouse getWarehouseById(Integer wid) throws Exception;
    int addWarehouse(Warehouse warehouse) throws Exception;
    int updateWarehouse(Warehouse warehouse) throws Exception;
    int deleteWarehouse(Integer wid) throws Exception;
}
