package com.sxt.service;

import com.sxt.pojo.User;
import java.util.List;

public interface UserService {
    User login(String username, String password) throws Exception;
    User getUserById(Integer uid) throws Exception;
    List<User> getAllUsers() throws Exception;
    int addUser(User user) throws Exception;
    int updateUser(User user) throws Exception;
    int deleteUser(Integer uid) throws Exception;
}
