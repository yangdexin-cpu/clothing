package cn.edu.neusoft.clothingmall.service;

import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public interface UserService {
    User existUser(String number);

    int insertUser(User user);

    User getUser(User user);

    int updateUser(User user);  // 添加更新用户信息的方法

    List<User> getAllUsers();
    User getUserById(String id);
    void deleteUser(String id);
    List<User> searchUsers(String username, String nickname);

    int updateUserPassoword(User user);
}
