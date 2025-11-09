package com.example.dao;

import com.example.dto.BillScheduleMovieStatistics;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BillDAO extends DAO {

    private final String SELECT_BILLS_BY_SCHEDULE_2 = "SELECT " +
        "    b.id, b.created_date, b.total_amount, b.status, " +
        "    b.ticket_seller_table_id, b.customer_table_id, " +
        "    COUNT(t.id) as ticket_count, " +
        "    COALESCE(SUM(t.fare), 0) as total_revenue " +
        "FROM " +
        "    bill_table b " +
        "INNER JOIN " +
        "    ticket_table t ON b.id = t.bill_table_id " +
        "WHERE " +
        "    t.schedule_movie_table_id = ? " +
        "    AND b.status = 'PAID' " +
        "GROUP BY " +
        "    b.id, b.created_date, b.total_amount, b.status, " +
        "    b.ticket_seller_table_id, b.customer_table_id " +
        "ORDER BY " +
        "    b.created_date DESC, b.id DESC";


    public List<BillScheduleMovieStatistics> getBillsWithStatisticsByScheduleId(Long scheduleId) {
        List<BillScheduleMovieStatistics> bills = new ArrayList<>();

        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(SELECT_BILLS_BY_SCHEDULE_2)) {

            stmt.setLong(1, scheduleId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    BillScheduleMovieStatistics bill = new BillScheduleMovieStatistics(
                            rs.getInt("id"),
                            rs.getDate("created_date").toLocalDate(),
                            rs.getDouble("total_amount"),
                            rs.getString("status"),
                            rs.getInt("ticket_seller_table_id"),
                            rs.getInt("customer_table_id"),
                            scheduleId,
                            rs.getInt("ticket_count"),
                            rs.getDouble("total_revenue"));
                    bills.add(bill);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error BillStatisticsDAO getBillsWithStatisticsByScheduleId(): " + e.getMessage());
            e.printStackTrace();
        }

        return bills;
    }

//    private final String SELECT_BILLS_BY_SCHEDULE = "SELECT DISTINCT b.* " +
//            "FROM bill_table b " +
//            "INNER JOIN ticket_table t ON b.id = t.bill_table_id " +
//            "WHERE t.schedule_movie_table_id = ? " +
//            "AND b.status = 'PAID' " +
//            "ORDER BY b.created_date DESC, b.id DESC";

//    @Deprecated
//    public List<BillTable> getBillsByScheduleId(Long scheduleId) {
//        List<BillTable> bills = new ArrayList<>();
//        List<BillScheduleMovieStatistics> response = new ArrayList<>();
//
//        try (Connection conn = getDataSource().getConnection();
//                PreparedStatement stmt = conn.prepareStatement(SELECT_BILLS_BY_SCHEDULE)) {
//
//            stmt.setLong(1, scheduleId);
//
//            try (ResultSet rs = stmt.executeQuery()) {
//                while (rs.next()) {
//                    BillTable bill = new BillTable(
//                            rs.getInt("id"),
//                            rs.getDate("created_date").toLocalDate(),
//                            rs.getDouble("total_amount"),
//                            rs.getString("status"),
//                            rs.getInt("ticket_seller_table_id"),
//                            rs.getInt("customer_table_id"));
//                    bills.add(bill);
//                }
//            }
//
//        } catch (SQLException e) {
//            System.out.println("Error BillStatisticsDAO getBillsByScheduleId(): " + e.getMessage());
//            e.printStackTrace();
//        }
//
//        return bills;
//    }
//
//
//    public int getTicketCountByBillAndSchedule(int billId, Long scheduleId) {
//        String query = "SELECT COUNT(*) as ticket_count " +
//                "FROM ticket_table " +
//                "WHERE bill_table_id = ? AND schedule_movie_table_id = ?";
//
//        try (Connection conn = getDataSource().getConnection();
//                PreparedStatement stmt = conn.prepareStatement(query)) {
//
//            stmt.setInt(1, billId);
//            stmt.setLong(2, scheduleId);
//
//            try (ResultSet rs = stmt.executeQuery()) {
//                if (rs.next()) {
//                    return rs.getInt("ticket_count");
//                }
//            }
//
//        } catch (SQLException e) {
//            System.out.println("Error BillStatisticsDAO getTicketCountByBillAndSchedule(): " + e.getMessage());
//        }
//
//        return 0;
//    }
//
//
//    public double getRevenueByBillAndSchedule(int billId, Long scheduleId) {
//        String query = "SELECT COALESCE(SUM(fare), 0) as total_revenue " +
//                "FROM ticket_table " +
//                "WHERE bill_table_id = ? AND schedule_movie_table_id = ?";
//
//        try (Connection conn = getDataSource().getConnection();
//                PreparedStatement stmt = conn.prepareStatement(query)) {
//
//            stmt.setInt(1, billId);
//            stmt.setLong(2, scheduleId);
//
//            try (ResultSet rs = stmt.executeQuery()) {
//                if (rs.next()) {
//                    return rs.getDouble("total_revenue");
//                }
//            }
//
//        } catch (SQLException e) {
//            System.out.println("Error BillStatisticsDAO getRevenueByBillAndSchedule(): " + e.getMessage());
//        }
//
//        return 0;
//    }
}
