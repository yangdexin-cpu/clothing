package cn.edu.neusoft.clothingmall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.clothingmall.dao.AddressDao;
import cn.edu.neusoft.clothingmall.entity.Address;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class AddressDaoImpl implements AddressDao {
    private RowMapper<Address> rowMapper=new RowMapper<Address>() {

        @Override
        public Address mapRow(ResultSet rs, int rowNum) throws SQLException {
            Address address=new Address();
            address.setId(rs.getNString("id"));
            address.setUserId(rs.getNString("user_id"));
            address.setProvince(rs.getString("province"));
            address.setCity(rs.getString("city"));
            address.setDistrict(rs.getString("district"));
            address.setDetailAddress(rs.getNString("detail_address"));
            return address;
        }
    };
    @Override
    public PageInfo<Address> selectAddressPageListByUserId(String userId, Integer page) {
        String sql = "select * from address where user_id=?";
        try {
            return JDBCTemplate.getPage(sql,rowMapper,new Object[]{userId},page);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public int insertAddress(Address address) {
        String sql = "INSERT INTO address (id, user_id, province, " +
                "city, district, detail_address ) VALUES ( ?, ?, ?, ?, ?, ? )";
        try {
            return  JDBCTemplate.update(sql, address.getId(),address.getUserId(),
                    address.getProvince(),address.getCity(),address.getDistrict(),
                    address.getDetailAddress());
        } catch (Exception e){
            e.printStackTrace();
        }
        return 0;
    }
    @Override
    public int updateAddress(Address address) {
        String sql = "UPDATE address SET user_id=?, province=?, " +
                "city=?, district=?, detail_address=? WHERE id=?";
        return  JDBCTemplate.update(sql,address.getUserId(),
                address.getProvince(),address.getCity(),address.getDistrict(),
                address.getDetailAddress(),address.getId());
    }

    @Override
    public int deleteAddress(String addressId) {
        String sql = "DELETE FROM ADDRESS WHERE ID = ?";
        return JDBCTemplate.update(sql, addressId);
    }
    @Override
    public List<Address> getAddressList(String id) {
        String sql = "select * from address where user_id=?";
        return JDBCTemplate.query(sql,rowMapper,id);
    }

    @Override
    public Address getAddressById(String addressId) {
        String sql = "SELECT * FROM address WHERE id = ?";
        try {
            return JDBCTemplate.queryForObject(sql, rowMapper, addressId);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
