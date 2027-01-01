package com.jewelry.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        try {
            String databasePath = System.getenv("JEWELRY_DB_PATH");

            if (databasePath == null || databasePath.isBlank()) {
                throw new IllegalStateException(
                    "JEWELRY_DB_PATH environment variable is not configured."
                );
            }

            Class.forName("org.sqlite.JDBC");

            String url = "jdbc:sqlite:" + databasePath;

            Connection con = DriverManager.getConnection(url);

            System.out.println("SQLite Connected Successfully");

            return con;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
