package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.ShopDao;
import cn.edu.neusoft.clothingmall.entity.Shop;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
public class  ShopDaoImpl implements ShopDao {
    private RowMapper<Shop> rowMapper=new RowMapper<Shop>() {
        @Override
        public Shop mapRow(ResultSet rs, int rowNum) throws SQLException {
            Shop shop=new Shop();
            shop.setId(rs.getNString("id"));
            shop.setCreateAt(rs.getDate("create_at"));
            shop.setName(rs.getString("name"));
            shop.setDescription(rs.getString("description"));
            shop.setBusinessTime(rs.getString("business_time"));
            shop.setPhone(rs.getNString("phone"));
            shop.setTheme(rs.getString("theme"));
            shop.setOwnerUser(rs.getString("owner_user"));
            shop.setLogo(rs.getString("logo"));
            shop.setSelfSupport(rs.getBoolean("is_self_support"));
            shop.setCheckState(rs.getInt("check_state"));
            shop.setBusinessState(rs.getInt("business_state"));
            return shop;
        }
    };
    @Override
    public List<Shop> getShopList() {
        String sql = "select * from clothing_shop order by create_at desc";
        return JDBCTemplate.query(sql, rowMapper , null);
    }
    @Override
    public Shop getShopByShopId(String shopId) {
        String sql = "select * from clothing_shop where id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, shopId);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
    @Override
    public PageInfo<Shop> getAllShops(Integer page) {
        String sql = "SELECT * FROM clothing_shop";
        try {
            return JDBCTemplate.getPage(sql, rowMapper, page);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public int insertShop(Shop shop) {
        String sql = "INSERT INTO clothing_shop(id, create_at, name, description, business_time, phone, theme, owner_user, logo, is_self_support, check_state, business_state) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        return JDBCTemplate.update(sql,
                shop.getId(),
                shop.getCreateAt(),
                shop.getName(),
                shop.getDescription(),
                shop.getBusinessTime(),
                shop.getPhone(),
                shop.getTheme(),
                shop.getOwnerUser(),
                shop.getLogo(),
                shop.getSelfSupport(),
                shop.getCheckState(),
                shop.getBusinessState());
    }

    @Override
    public void deleteShop(String id) {
        String sql = "DELETE FROM clothing_shop WHERE id = ?";
        JDBCTemplate.update(sql, id);
    }
    @Override
    public int updateShop(Shop shop) {
        String sql = "UPDATE clothing_shop SET name=?, description=?, business_time=?, phone=?, theme=?, is_self_support=? WHERE id=?";
        return JDBCTemplate.update(sql,
                shop.getName(),
                shop.getDescription(),
                shop.getBusinessTime(),
                shop.getPhone(),
                shop.getTheme(),
                shop.getSelfSupport(),
                shop.getId());
    }

    @Override
    public List<Shop> searchShops(String name) {
        String sql = "SELECT * FROM clothing_shop WHERE name LIKE ?";
        return JDBCTemplate.query(sql, rowMapper, "%" + name + "%");
    }

}
