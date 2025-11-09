package com.example.dao;

import com.example.dto.RevenueStatistics;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class RevenueStatisticsDAO extends DAO {

    private static final String SELECT_REVENUE_BY_YEAR = "SELECT EXTRACT(YEAR FROM created_date) AS year, SUM(total_amount) AS total_revenue "
            +
            "FROM bill_table " +
            "WHERE EXTRACT(YEAR FROM created_date) = ? AND status = 'PAID' " +
            "GROUP BY EXTRACT(YEAR FROM created_date)";

    public RevenueStatistics getRevenueOfYear(int year) {
        RevenueStatistics statistics = null;

        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(SELECT_REVENUE_BY_YEAR)) {

            // Gán giá trị cho tham số year
            stmt.setInt(1, year);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    statistics = new RevenueStatistics();
                    statistics.setYear(rs.getInt("year"));
                    statistics.setTotalRevenue(rs.getDouble("total_revenue"));
                } else {
                    // Nếu không có dữ liệu, trả về object với revenue = 0
                    statistics = new RevenueStatistics();
                    statistics.setYear(year);
                    statistics.setTotalRevenue(0.0);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error RevenueStatisticsDAO getRevenueOfYear(): " + e.getMessage());
            e.printStackTrace();
        }

        return statistics;
    }

}
