package cn.edu.neusoft.clothingmall.service.impl;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.utils.MD5Util;
import cn.edu.neusoft.clothingmall.dao.UserDao;
import cn.edu.neusoft.clothingmall.dao.impl.UserDaoImpl;
import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.clothingmall.service.UserService;

import java.util.Date;
import java.util.List;
import java.util.UUID;

public class UserServiceImpl implements UserService {

    UserDao userDao= new UserDaoImpl();
    @Override
    public User existUser(String number) {
        return userDao.selectUserByNumber(number);
    }

    @Override
    public int insertUser(User user) {
        user.setId(UUID.randomUUID().toString());//自动增加ID
        user.setCreateAt(new Date());
        user.setPasswordSecret(MD5Util.md5(user.getPassword()));
        return userDao.insertUser(user);
    }

    @Override
    public User getUser(User user) {
        User userInfo = userDao.selectUserByNumber(user.getNumber());
        if(userInfo==null){
            throw new ServiceException("用户不存在");
        }else{
            String inputPassword = MD5Util.md5(user.getPassword());
            if(inputPassword.equals(userInfo.getPasswordSecret())){
                return userInfo;
            } else {
                throw new ServiceException("密码错误");
            }
        }
    }

    @Override
    public int updateUser(User user) {
        return userDao.updateUser(user);
    }

    @Override
    public List<User> getAllUsers() {
        return userDao.getAllUsers();
    }

    @Override
    public User getUserById(String id) {
        return userDao.getUserById(id);
    }

    @Override
    public void deleteUser(String id) {
        userDao.deleteUser(id);
    }

    @Override
    public List<User> searchUsers(String username, String nickname) {
        return userDao.searchUsers(username, nickname);
    }

    @Override
    public int updateUserPassoword(User user) {
        return userDao.updateUserPassoword(user);
    }
}
