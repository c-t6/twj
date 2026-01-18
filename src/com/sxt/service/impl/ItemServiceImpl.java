package com.sxt.service.impl;

import com.sxt.dao.ItemDao;
import com.sxt.dao.impl.ItemDaoImpl;
import com.sxt.pojo.Item;
import com.sxt.service.ItemService;

import java.util.List;

public class ItemServiceImpl implements ItemService {

    private ItemDao itemDao = new ItemDaoImpl();

    @Override
    public List<Item> getAllItems() throws Exception {
        return itemDao.getAllItems();
    }

    @Override
    public Item getItemById(Integer iid) throws Exception {
        return itemDao.getItemById(iid);
    }

    @Override
    public List<Item> getItemsByWarehouseId(Integer wid) throws Exception {
        return itemDao.getItemsByWarehouseId(wid);
    }

    @Override
    public int addItem(Item item) throws Exception {
        return itemDao.addItem(item);
    }

    @Override
    public int updateItem(Item item) throws Exception {
        return itemDao.updateItem(item);
    }

    @Override
    public int deleteItem(Integer iid) throws Exception {
        return itemDao.deleteItem(iid);
    }
}
