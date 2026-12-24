/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;
import java.sql.*;
import com.UniGig.model.User;
import util.DBConnection;

public class UserDAO {
    public String authenticateUser(User user){
        String email = user.getEmail();
        String pass = user.getPass();
        
        Connection con = null;
        Statement statement = null;
        ResultSet resultSet = null;
        String emailDB = " ";
        String passDB = " ";
        
        try{
            con = DBConnection.createConnection();
            statement = con.createStatement();
            resultSet = statement.executeQuery("SELECT email, password FROM users");
            
            while(resultSet.next()){
                emailDB = resultSet.getString("email");
                passDB = resultSet.getString("pass");
                
                if(email.equals(emailDB) && pass.equals(passDB)){
                    return "SUCCESS";
                }
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return "Invalid user credentials";
    }
    //new user register
    public String registerUser(User user){
        Connection con = null;
        PreparedStatement stmt = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "INSERT INTO users (full_name, email, student_number, password, phone_number, role)" + "VALUES (?, ?, ?, ?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, user.getFullName());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, user.getStudNum());
            stmt.setString(4, user.getPass());
            stmt.setString(5, user.getPhoneNum());
            stmt.setString(6, user.getRole());
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCSESS";
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return "Registration failed";
    }
    //get full information user based on email
    public User getUserByEmail(String email){
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "SELECT * FROM users WHERE email = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, email);
            rs = stmt.executeQuery();
            
            if(rs.next()){
                User user = new User();
                user.setUserID(rs.getInt("user_id"));
                user.setFullName(rs.getString("full_name"));
                user.setEmail(rs.getString("email"));
                user.setStudNum(rs.getString("student_number"));
                user.setPhoneNum(rs.getString("phone_number"));
                user.setRole(rs.getString("role"));
                return user;
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return null;
    }
}