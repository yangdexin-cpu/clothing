package cn.edu.neusoft.clothingmall.dao;

import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.framework.db.PageInfo;

import java.util.List;

public interface UserDao {
    User selectUserByNumber(String number);

    int insertUser(User user);

    int updateUser(User user);

    List<User> getAllUsers();

    User getUserById(String id);

    void deleteUser(String id);

    List<User> searchUsers(String username, String nickname);

    int updateUserPassoword(User user);
}
