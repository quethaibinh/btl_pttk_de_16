package com.example.dao;

import com.example.config.Env;
import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import javax.sql.DataSource;

public class DAO {

    private static HikariDataSource dataSource;

    static {
        try {
            Class.forName("org.postgresql.Driver");
            HikariConfig config = new HikariConfig();
            config.setJdbcUrl(Env.get("app.jdbcUrl"));
            config.setUsername(Env.get("app.username"));
            config.setPassword(Env.get("app.password"));

            // Cấu hình pool
            config.setMaximumPoolSize(10);       // tối đa 10 connection trong pool
            config.setMinimumIdle(2);            // giữ ít nhất 2 connection rảnh
            config.setIdleTimeout(30000);        // 30s đóng connection rảnh
            config.setMaxLifetime(1800000);      // 30 phút refresh connection

            dataSource = new HikariDataSource(config);
        } catch (Exception e) {
            System.out.println("Lỗi khi khởi tạo HikariCP" + e);
            throw new RuntimeException("Lỗi khi khởi tạo HikariCP", e);
        }
    }

    // Lấy DataSource để dùng ở chỗ khác
    public static DataSource getDataSource() {
        return dataSource;
    }

    // Đóng pool khi tắt ứng dụng
    public static void close() {
        if (dataSource != null) {
            dataSource.close();
        }
    }

}
