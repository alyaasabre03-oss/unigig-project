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
    public String authenticateUser(User user) {
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            con = DBConnection.createConnection();
            String sql = "SELECT email, password FROM users WHERE email = ? AND password = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, user.getEmail());
            stmt.setString(2, user.getPass());
            rs = stmt.executeQuery();

            if (rs.next()) {
                return "SUCCESS";
            }
        } catch (SQLException e) {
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
            String sql = "INSERT INTO users (full_name, email, student_number, password, phone_number, role) VALUES (?, ?, ?, ?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, user.getFullName());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, user.getStudNum());
            stmt.setString(4, user.getPass());
            stmt.setString(5, user.getPhoneNum());
            stmt.setString(6, user.getRole());
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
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
    // get full user details by user_id (used by myProfile.jsp)
    public User getUserByID(int userID) {
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            con = DBConnection.createConnection();
            String sql = "SELECT * FROM users WHERE user_id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, userID);
            rs = stmt.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setUserID(rs.getInt("user_id"));
                user.setFullName(rs.getString("full_name"));
                user.setEmail(rs.getString("email"));
                user.setStudNum(rs.getString("student_number"));
                user.setPhoneNum(rs.getString("phone_number"));
                user.setRole(rs.getString("role"));
                // Uncomment below only if your users table has a created_at column:
                // user.setCreatedAt(rs.getTimestamp("created_at"));
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return null;
    }

    // update full name and phone number (used by UpdateProfileServlet)
    public boolean updateProfile(int userID, String fullName, String phoneNum) {
        Connection con = null;
        PreparedStatement stmt = null;

        try {
            con = DBConnection.createConnection();
            String sql = "UPDATE users SET full_name = ?, phone_number = ? WHERE user_id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, fullName);
            stmt.setString(2, phoneNum);
            stmt.setInt(3, userID);

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return false;
    }

    // update password (used by UpdateProfileServlet)
    public boolean updatePassword(int userID, String currentPass, String newPass) {
        Connection con = null;
        PreparedStatement stmt = null;

        try {
            con = DBConnection.createConnection();
            String sql = "UPDATE users SET password = ? WHERE user_id = ? AND password = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, newPass);
            stmt.setInt(2, userID);
            stmt.setString(3, currentPass);

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return false;
    }
    //calculate total user
    public int getTotalUsers(){
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;

        try {
            con = DBConnection.createConnection();
            String sql = "SELECT COUNT(*) FROM users";
            stmt = con.prepareStatement(sql);
            rs = stmt.executeQuery();

            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return total;
    }
    //calculate total user  by role
    public int getUserByRole(String role){
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;

        try {
            con = DBConnection.createConnection();
            String sql = "SELECT COUNT(*) FROM users WHERE role = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, role);
            rs = stmt.executeQuery();

            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return total;
    }
}