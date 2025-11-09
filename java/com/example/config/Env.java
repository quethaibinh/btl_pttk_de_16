package com.example.config;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class Env {

    private static final Properties props = new Properties();

    static {
        try (InputStream input = Env.class.getClassLoader().getResourceAsStream("application.properties")) {
            if (input != null) {
                props.load(input);
            } else {
                throw new RuntimeException("Không tìm thấy file config.properties");
            }
        } catch (IOException e) {
            throw new RuntimeException("Lỗi khi load file config.properties", e);
        }
    }

    public static String get(String key) {
        return props.getProperty(key);
    }

    public static int getInt(String key) {
        return Integer.parseInt(props.getProperty(key));
    }

}
