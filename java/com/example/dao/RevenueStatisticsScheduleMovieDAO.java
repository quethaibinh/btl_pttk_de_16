package com.example.dao;

import com.example.dto.ScheduleMovieStatistics;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class RevenueStatisticsScheduleMovieDAO extends DAO {

    private final String SELECT_SCHEDULE_MOVIE = "SELECT s.*, " +
            " COALESCE(SUM(t.fare), 0) AS total_revenue " +
            " FROM schedule_movie_table AS s " +
            " LEFT JOIN ticket_table AS t ON s.id = t.schedule_movie_table_id " +
            " LEFT JOIN bill_table AS b ON t.bill_table_id = b.id AND b.status = 'PAID' " +
            " WHERE s.movie_table_id = ? " +
            " GROUP BY s.id, s.start_time, s.end_time, s.show_date, s.screening_room_table_id, s.movie_table_id " +
            " ORDER BY s.show_date, s.start_time;";

    public List<ScheduleMovieStatistics> getScheduleByMovie(Long movieId) {
        List<ScheduleMovieStatistics> res = new ArrayList<>();
        try (Connection conn = getDataSource().getConnection();
                PreparedStatement stmt = conn.prepareStatement(SELECT_SCHEDULE_MOVIE)) {

            stmt.setLong(1, movieId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    double revenue = rs.getDouble("total_revenue");
                    ScheduleMovieStatistics stats = new ScheduleMovieStatistics(revenue,
                            rs.getLong("id"),
                            rs.getDate("show_date").toLocalDate(),
                            rs.getTime("start_time").toLocalTime(),
                            rs.getTime("end_time").toLocalTime(),
                            rs.getLong("screening_room_table_id"),
                            rs.getLong("movie_table_id"));
                    res.add(stats);
                }
            }
        } catch (Exception e) {
            System.out.println("error RevenueStatisticsScheduleMovieDAO -> getScheduleByMovie(): " + e.getMessage());
        }
        return res;
    }

}
