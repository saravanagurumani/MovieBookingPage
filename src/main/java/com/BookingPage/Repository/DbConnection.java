package com.BookingPage.Repository;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DbConnection {

    private static final String url="jdbc:mysql://localhost:3306/booking_page";
    private static final String user="root";
    private static final String pw="Saravana@2001";

    public static Connection getconnection() throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection connection= DriverManager.getConnection(url,user,pw);
        if (connection != null) {
            System.out.println(" Database Connected Successfully!");
        } else {
            System.out.println(" Database Connection Failed!");
        }
        return connection;
    }
}
