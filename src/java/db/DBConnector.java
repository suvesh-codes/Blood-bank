/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

/**
 *
 * @author nagar
 */
public class DBConnector {
    
    private static Connection connection;
    private static Statement statement;

    public static Connection getConnection() 
    {
        try {
            if (connection == null || connection.isClosed()) {
                String url = "jdbc:mysql://localhost:3306/blood_donation"; 
                String user = "root";        
                String password = "shourya@123";  

                Class.forName("com.mysql.cj.jdbc.Driver");
                connection = DriverManager.getConnection(url, user, password);
                System.out.println("✅ Connected to MySQL successfully!");
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        return connection;
    }

    public static Statement getStatement() {
        try {
            if (statement == null || statement.isClosed()) {
                Connection con = getConnection();
                statement = con.createStatement();
            }
        } 
        catch (SQLException e) 
        {
            System.out.println(e);
        }
        return statement;
}
}
