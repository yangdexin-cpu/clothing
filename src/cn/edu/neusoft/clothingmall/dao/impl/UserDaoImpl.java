package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.UserDao;
import cn.edu.neusoft.clothingmall.entity.User;
import cn.edu.neusoft.framework.utils.MD5Util;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

public class UserDaoImpl implements UserDao {
    private RowMapper<User> rowMapper=new RowMapper<User>(){
        @Override
        public User mapRow(ResultSet rs, int rowNum) throws SQLException {
            User user=new User();
            user.setId(rs.getString("id"));
            user.setCreateAt(rs.getDate("create_at"));
            user.setNumber(rs.getString("number"));
            user.setPasswordSecret(rs.getString("password_secret"));
            user.setEmail(rs.getNString("email"));
            user.setNickname(rs.getString("nickname"));
            user.setAvatar(rs.getString("avatar"));
            user.setPhone(rs.getString("phone"));
            user.setIsSuperAdmin(rs.getBoolean("is_super_admin"));
            user.setSex(rs.getInt("sex"));
            return user;
        }
    };
    @Override
    public User selectUserByNumber(String number) {
        String sql = "select * from clothing_user where number = ?";
        List<User> userList = JDBCTemplate.query(sql,rowMapper,number);
        if (userList.size()>0){
            return userList.get(0);
        }else {
            return null;
        }
    }

    @Override
    public int insertUser(User row) {
        String sql="INSERT INTO clothing_user(id, create_at, number, password_secret, email, nickname, avatar, phone, is_super_admin, sex) VALUES (?,?,?,?,?,?,?,?,?,?)";
        return JDBCTemplate.update(sql,row.getId(),new Date(),row.getNumber(),row.getPasswordSecret(),row.getEmail(),row.getNickname(),row.getAvatar(),row.getPhone(),row.getIsSuperAdmin(),row.getSex());
    }
    @Override
    public int updateUser(User user) {
        String sql = "UPDATE clothing_user SET nickname=?, email=?, phone=?, sex=?, is_super_admin=? WHERE id=?";
        return JDBCTemplate.update(sql,
                user.getNickname(),
                user.getEmail(),
                user.getPhone(),
                user.getSex(),
                user.getIsSuperAdmin(),
                user.getId());
    }



    @Override
    public List<User> getAllUsers() {
        String sql = "SELECT * FROM clothing_user";
        try {
            return JDBCTemplate.query(sql, rowMapper );
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
    @Override
    public User getUserById(String id) {
        String sql = "SELECT * FROM clothing_user WHERE id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, id);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
    @Override
    public void deleteUser(String id) {
        String sql = "DELETE FROM clothing_user WHERE id = ?";
        JDBCTemplate.update(sql, id);
    }
    @Override
    public List<User> searchUsers(String username, String nickname) {
            String sql = "SELECT * FROM clothing_user WHERE number LIKE ? and nickname LIKE ?";
            return JDBCTemplate.query(sql, rowMapper, "%" + nickname + "%","%" + username + "%");
    }

    @Override
    public int updateUserPassoword(User user) {
        String sql = "UPDATE clothing_user SET password_secret=? where id =?";
        return JDBCTemplate.update(sql, MD5Util.md5(user.getPassword()),user.getId());
    }
}
