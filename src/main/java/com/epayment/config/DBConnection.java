package com.epayment.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:postgresql://localhost:5432/epayment_db";
    private static final String USER = "postgres";
    // REPLACE WITH YOUR ACTUAL POSTGRES PASSWORD
    private static final String PASSWORD = "postgres";

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("org.postgresql.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            System.out.println("DB ERROR: " + e.getMessage());
        }
        return con;
    }
}