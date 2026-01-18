package com.sxt.service.impl;

import com.sxt.dao.UserDao;
import com.sxt.dao.impl.UserDaoImpl;
import com.sxt.pojo.User;
import com.sxt.service.UserService;

import java.util.List;

public class UserServiceImpl implements UserService {

    private UserDao userDao = new UserDaoImpl();

    @Override
    public User login(String username, String password) throws Exception {
        return userDao.getUserByUsernameAndPassword(username, password);
    }

    @Override
    public User getUserById(Integer uid) throws Exception {
        return userDao.getUserById(uid);
    }

    @Override
    public List<User> getAllUsers() throws Exception {
        return userDao.getAllUsers();
    }

    @Override
    public int addUser(User user) throws Exception {
        return userDao.addUser(user);
    }

    @Override
    public int updateUser(User user) throws Exception {
        return userDao.updateUser(user);
    }

    @Override
    public int deleteUser(Integer uid) throws Exception {
        return userDao.deleteUser(uid);
    }
}
