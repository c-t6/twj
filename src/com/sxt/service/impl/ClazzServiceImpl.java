package com.sxt.service.impl;

import com.sxt.dao.ClazzDao;
import com.sxt.dao.impl.ClazzDaoImpl;
import com.sxt.pojo.Clazz;
import com.sxt.service.ClazzService;

import java.util.List;

public class ClazzServiceImpl implements ClazzService {

    private ClazzDao clazzDao = new ClazzDaoImpl();

    @Override
    public List<Clazz> getAll() throws Exception {
        return clazzDao.getAll();
    }

    @Override
    public int addClazz(Clazz clazz) throws Exception {
        return clazzDao.addClazz(clazz);
    }

    @Override
    public List<Clazz> getPage(int pageNum, int pageSize) throws Exception {
        int offset = (pageNum - 1) * pageSize;
        return clazzDao.getPage(offset, pageSize);
    }

    public int getTotalPage(int pageSize) throws Exception {
        int totalRecords = clazzDao.getTotalCount();
        return (int) Math.ceil((double) totalRecords / pageSize);
    }
    @Override
    public Clazz getById(int cid) throws Exception {
        return clazzDao.getById(cid);
    }

    @Override
    public boolean update(Clazz clazz) throws Exception {
        return clazzDao.update(clazz);
    }
    @Override
    public boolean delete(int cid) throws Exception {
        return clazzDao.delete(cid);
    }
    public int getTotalCount() throws Exception {
        int totalRecords = clazzDao.getTotalCount();
        return totalRecords;
    }
}
