package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://127.0.0.1:3306/codenest";
    private static final String USER = "root";
    private static final String PASSWORD = "Shivamgoyal@65";  // change this

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Database Connected Successfully");

        } catch (ClassNotFoundException e) {
            System.out.println("MySQL Driver Not Found");
            e.printStackTrace();

        } catch (SQLException e) {
            System.out.println("Database Connection Failed");
            e.printStackTrace();
        }

        return con;
    }
}