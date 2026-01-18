package com.sxt.service;

import com.sxt.pojo.Item;
import java.util.List;

public interface ItemService {
    List<Item> getAllItems() throws Exception;
    Item getItemById(Integer iid) throws Exception;
    List<Item> getItemsByWarehouseId(Integer wid) throws Exception;
    int addItem(Item item) throws Exception;
    int updateItem(Item item) throws Exception;
    int deleteItem(Integer iid) throws Exception;
}
