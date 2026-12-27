package com.campus.market.util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public final class DBUtil {
    private static final Properties PROPS = new Properties();

    static {
        try (InputStream in = DBUtil.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (in != null) {
                PROPS.load(in);
            }
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (Exception e) {
            throw new ExceptionInInitializerError("加载数据库驱动或 db.properties 失败: " + e.getMessage());
        }
    }

    private DBUtil() {}

    public static Connection getConnection() throws SQLException {
        // 容器部署时优先读取环境变量，其次 JVM -D 参数（便于 IDE 内直接运行），最后 db.properties（口令外置，避免明文入库）
        String host = firstNonBlank(System.getenv("DB_HOST"), System.getProperty("DB_HOST"), PROPS.getProperty("db.host"), "localhost");
        String port = firstNonBlank(System.getenv("DB_PORT"), System.getProperty("DB_PORT"), PROPS.getProperty("db.port"), "3306");
        String name = firstNonBlank(System.getenv("DB_NAME"), System.getProperty("DB_NAME"), PROPS.getProperty("db.name"), "campus_market");
        String user = firstNonBlank(System.getenv("DB_USER"), System.getProperty("DB_USER"), PROPS.getProperty("db.user"), "root");
        String pwd  = firstNonBlank(System.getenv("DB_PWD"),  System.getProperty("DB_PWD"),  PROPS.getProperty("db.password"), "123456");
        String url = "jdbc:mysql://" + host + ":" + port + "/" + name
                + "?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8&allowPublicKeyRetrieval=true";
        return DriverManager.getConnection(url, user, pwd);
    }

    private static String firstNonBlank(String... values) {
        for (String v : values) {
            if (v != null && !v.trim().isEmpty()) return v.trim();
        }
        return "";
    }
}
