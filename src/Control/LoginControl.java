/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

package Control;

import View.MainFrame;
import java.sql.*;
import javax.swing.JOptionPane;

public class LoginControl {

    Connection con = JDBC.DBConnect();
  

    
    public void AdLogin(String Userid, String Password) {
        ResultSet rst ;
        PreparedStatement pst ;
        try {
           

            // SQL query to check credentials
            String sql = "SELECT * FROM login WHERE userID = ? AND password = ?";
            pst = con.prepareStatement(sql);
            pst.setString(1, Userid);
            pst.setString(2, Password);

            rst = pst.executeQuery();
            // If a record is found, the credentials are valid
            if (rst.next()) {
                // Successful login
                JOptionPane.showMessageDialog(null, "Login Successful!");
                new MainFrame().setVisible(true); // Open MainFrame
            } else {
                // Invalid credentials
                JOptionPane.showMessageDialog(null, "Invalid User ID or Password!", "Login Failed", JOptionPane.ERROR_MESSAGE);
                
            }

        } catch (SQLException ex) {
            System.out.println("Invalid User ID or Password! " + ex.getMessage());

        }
        
    }
}
