package com.example.dao;

import com.example.dto.MovieStatistics;
import com.example.model.MovieTable;

import javax.xml.transform.Result;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

public class RevenueStatisticsMovieDAO extends DAO {

    // Dùng COALESCE để hiển thị 0 thay vì NULL cho những phim chưa bán được vé nào
    // và LEFTJOIN
    private final String SELECT_REVENUE_MOVIES = "SELECT m.*, " +
            " COALESCE(SUM(t.fare), 0) AS total_revenue " +
            " FROM movie_table AS m " +
            " LEFT JOIN schedule_movie_table AS s ON m.id = s.movie_table_id " +
            " LEFT JOIN ticket_table AS t ON s.id = t.schedule_movie_table_id " +
            " LEFT JOIN bill_table AS b ON t.bill_table_id = b.id AND b.status = 'PAID' " +
            " WHERE m.release_date >= ? AND m.release_date <= ?" +
            " GROUP BY m.id, m.name, m.movie_type, m.duration, m.release_date, m.description;";

    private final String SELECT_MOVIE_BY_Id = "SELECT m.*, " +
            " COALESCE(SUM(t.fare), 0) AS total_revenue " +
            " FROM movie_table AS m " +
            " LEFT JOIN schedule_movie_table AS s ON m.id = s.movie_table_id " +
            " LEFT JOIN ticket_table AS t ON s.id = t.schedule_movie_table_id " +
            " LEFT JOIN bill_table AS b ON t.bill_table_id = b.id AND b.status = 'PAID' " +
            " WHERE m.id = ? " +
            " GROUP BY m.id, m.name, m.movie_type, m.duration, m.release_date, m.description;";

    public List<MovieStatistics> getMovieStatisticsByDate(LocalDate startDate, LocalDate endDate) {
        List<MovieStatistics> res = new ArrayList<>();
        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(SELECT_REVENUE_MOVIES)) {

            stmt.setDate(1, Date.valueOf(startDate));
            stmt.setDate(2, Date.valueOf(endDate));
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    double revenue = rs.getDouble("total_revenue");
                    MovieStatistics stats = new MovieStatistics(revenue,
                            rs.getLong("id"),
                            rs.getString("name"),
                            rs.getString("movie_type"),
                            rs.getTime("duration").toLocalTime(),
                            rs.getDate("release_date").toLocalDate(),
                            rs.getString("description"));
                    res.add(stats);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error RevenueStatisticsDAO getRevenueOfYear(): " + e.getMessage());
            e.printStackTrace();
        }

        return res;
    }

    public MovieStatistics getMovieById(Long id) throws Exception {
        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(SELECT_MOVIE_BY_Id)) {

            stmt.setLong(1, id);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new MovieStatistics(rs.getDouble("total_revenue"),
                            rs.getLong("id"),
                            rs.getString("name"),
                            rs.getString("movie_type"),
                            rs.getTime("duration").toLocalTime(),
                            rs.getDate("release_date").toLocalDate(),
                            rs.getString("description"));
                }
            }

        } catch (SQLException e) {
            System.out.println("Error RevenueStatisticsMovieDAO getMovieById(): " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Không thể tải thông tin phim: " + e.getMessage());
        }

        return null;
    }

}
