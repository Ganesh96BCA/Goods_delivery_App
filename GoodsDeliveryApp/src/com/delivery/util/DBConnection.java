
package com.delivery.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL = System.getenv()
        .getOrDefault("DB_URL",
            "jdbc:mysql://localhost:3306/GoodsDeliveryApp");

    private static final String USER =
        System.getenv("DB_USER");

    private static final String PASSWORD =
        System.getenv("DB_PASSWORD");

    public static Connection getConnection() throws Exception {

        if (USER == null || PASSWORD == null) {
            throw new IllegalStateException(
                "Database credentials are not configured. "
                + "Set DB_USER and DB_PASSWORD environment variables."
            );
        }

        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
