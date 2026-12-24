/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package util;
import java.sql.*;

public class DBConnection {
    private static final String URL = "jdbc:derby://localhost:1527/siswaGigs [app on APP]";
    private static final String USER = "app";
    private static final String PASS = "app";
    
    public static Connection createConnection() throws SQLException{
        Connection conn = null;
        try{
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            conn = DriverManager.getConnection(URL, USER, PASS);
        } catch(ClassNotFoundException e){
            e.printStackTrace();
        }
        return conn;
    }
}
