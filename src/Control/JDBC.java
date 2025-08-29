/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
 /*
package Control;

import java.sql.*;
public class JDBC {
    
    public static Connection DBConnect(){
        Connection c1 = null;
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            c1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/library", "admin", "1234");
            System.out.println("Connected to the database successfully!");
            return c1;
        }catch (ClassNotFoundException ex){
            System.out.println("JDBC Driver not found:"+ ex.getMessage());
        }catch(SQLException ex){
            System.out.println("Databaseconnection error:"+ex.getMessage());
        
        }
        return null;
    }
}
 */
package Control;

import java.sql.*;

public class JDBC {

    // Method to establish database connection
    public static Connection DBConnect() {
        Connection con = null;
        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect to the database
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/library", 
                    "admin", 
                    "1234" 
            );
            System.out.println("Connected to the database successfully!");
        } catch (ClassNotFoundException ex) {
            System.out.println("JDBC Driver not found: " + ex.getMessage());
        } catch (SQLException ex) {
            System.out.println("Database connection error: " + ex.getMessage());
        }
        return con;
    }
}
