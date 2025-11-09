package com.example.dao;


import com.example.model.MemberTable;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class MemberDAO extends DAO{

    private static final String SELECT_USER_BY_USERNAME = "SELECT * FROM member_table WHERE username = ?";

    public MemberTable findMemberByUserName(String username) {
        try (Connection conn = getDataSource().getConnection();
             PreparedStatement stmt = conn.prepareStatement(SELECT_USER_BY_USERNAME);) {

            // Gán giá trị cho dấu ? trong SQL
            stmt.setString(1, username);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    MemberTable member = new MemberTable(rs.getLong("id"),
                            rs.getString("name"),
                            rs.getString("username"),
                            rs.getString("password"),
                            rs.getDate("birthdate").toLocalDate(),
                            rs.getString("address"),
                            rs.getString("email"),
                            rs.getString("phone"),
                            rs.getString("role"),
                            rs.getString("note")
                    );

                    return member;
                }
            }
        }catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return null;

    }
}