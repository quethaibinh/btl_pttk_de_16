package com.example.dao;

import com.example.model.MembershipCardTable;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public class MembershipCardDAO extends DAO {

    public MembershipCardDAO() {
        super();
    }

    /**
     * Lấy thẻ thành viên của khách hàng (thẻ mới nhất)
     */
    public MembershipCardTable getCardByCustomerId(Long customerId) {
        String sql = "SELECT * FROM membership_card_table WHERE customer_table_id = ? ORDER BY register_date DESC LIMIT 1";

        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setLong(1, customerId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new MembershipCardTable(
                        rs.getLong("id"),
                        rs.getLong("customer_table_id"),
                        rs.getString("name"),
                        rs.getString("phone"),
                        rs.getString("email"),
                        rs.getString("address"),
                        rs.getString("card_number"),
                        rs.getDate("register_date").toLocalDate(),
                        rs.getString("card_type"),
                        rs.getDate("expiry_date") != null ? rs.getDate("expiry_date").toLocalDate() : null,
                        rs.getDouble("reward_point"),
                        rs.getString("status"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Kiểm tra xem khách hàng đã có thẻ thành viên còn hiệu lực chưa
     */
    public boolean hasActiveCard(Long customerId) {
        String sql = "SELECT COUNT(*) FROM membership_card_table WHERE customer_table_id = ? AND status = 'ACTIVE'";

        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setLong(1, customerId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Đăng ký thẻ thành viên mới (saveRegister theo diagram)
     */
    public Long saveRegister(MembershipCardTable card) {
        String sql = "INSERT INTO membership_card_table (customer_table_id, card_number, card_type, register_date, expiry_date, reward_point, status) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?) RETURNING id";

        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setLong(1, card.getCustomerTableId());
            stmt.setString(2, card.getCardNumber());
            stmt.setString(3, card.getCardType());
            stmt.setDate(4,card.getRegisterDate() != null ? Date.valueOf(card.getRegisterDate()): null);
            stmt.setDate(5, card.getExpiryDate() != null ? Date.valueOf(card.getExpiryDate()) : null);
            stmt.setDouble(6, card.getRewardPoint() != null ? card.getRewardPoint() : 0.0);
            stmt.setString(7, card.getStatus());

            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getLong("id");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Generate mã thẻ duy nhất
     */
    public String generateCardNumber() {
        String prefix = "CARD";
        long timestamp = System.currentTimeMillis();
        int random = new Random().nextInt(9000) + 1000; // 4 chữ số ngẫu nhiên
        return prefix + timestamp + random;
    }

}
