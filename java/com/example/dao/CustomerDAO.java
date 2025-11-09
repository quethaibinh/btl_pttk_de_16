package com.example.dao;

import com.example.model.CustomerTable;

import java.sql.*;

public class CustomerDAO extends DAO {

    public CustomerDAO() {
        super();
    }

    /**
     * Lấy thông tin Customer theo ID
     */
    public CustomerTable getCustomerById(Long customerId) {
        String sql = "SELECT * FROM member_table WHERE id = ? AND role = 'CUSTOMER'";

        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setLong(1, customerId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new CustomerTable(
                        rs.getLong("id"),
                        rs.getString("name"),
                        rs.getString("username"),
                        rs.getString("password"),
                        rs.getDate("birth") != null ? rs.getDate("birth").toLocalDate() : null,
                        rs.getString("address"),
                        rs.getString("email"),
                        rs.getString("phone"),
                        rs.getString("role"),
                        rs.getString("note"),
                        rs.getString("customer_type"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Cập nhật thông tin Customer
     */
    public boolean updateCustomer(CustomerTable customer) {
        String sql = "UPDATE member_table SET name = ?, birth = ?, phone = ?, email = ?, address = ?, customer_type = ? WHERE id = ?";

        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, customer.getName());
            stmt.setDate(2, customer.getBirth() != null ? Date.valueOf(customer.getBirth()) : null);
            stmt.setString(3, customer.getPhone());
            stmt.setString(4, customer.getEmail());
            stmt.setString(5, customer.getAddress());
            stmt.setString(6, customer.getCustomerType());
            stmt.setLong(7, customer.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
