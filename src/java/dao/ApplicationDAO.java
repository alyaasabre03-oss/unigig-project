/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;
import java.sql.*;
import java.util.*;
import com.UniGig.model.Application;
import util.DBConnection;

public class ApplicationDAO {
    //student apply job
    public String applyJob(Application app){
        Connection con = null;
        PreparedStatement stmt = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "INSERT INTO application (job_id, user_id, application_status, hours_worked, verification_status)" + "VALUES (?, ?, ?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, app.getJobID());
            stmt.setInt(2, app.getUserID());
            stmt.setString(3, app.getAppStatus());
            stmt.setDouble(4, app.getHoursWorked());
            stmt.setString(5, app.getVerificationStatus());
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
            }
        }catch (SQLException e){
            e.printStackTrace();
        }
        return "Failed to submit application";
    }
    //staff manage status: Hired/Rejected
    public String updateAppStatus(int appID, String status){
        Connection con = null;
        PreparedStatement stmt = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "UPDATE application SET application_status = ? WHERE application_id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, status);
            stmt.setInt(2, appID);
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
            }
        }catch (SQLException e){
            e.printStackTrace();
        }
        return "Failed to update status";
    }
     //worked hours record and application status(for salary calculation)
    public String updateHoursWorked(int appID, double hoursWorked, String verificationStatus){
        Connection con = null;
        PreparedStatement stmt = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "UPDATE application SET hours_worked = ?, werification_status = ? WHERE application_id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setDouble(1, hoursWorked);
            stmt.setString(2, verificationStatus);
            stmt.setInt(3, appID);
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
            }
        }catch (SQLException e){
            e.printStackTrace();
        }
        return "Failed to update hours worked";
    }
     //student list application (dashboard)
    public List<Application> getAppByStudent(int userID){
        List<Application> list = new ArrayList<>();
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "SELECT * FROM application WHERE user_id = ? ORDER BY application_date DESC";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, userID);
            rs = stmt.executeQuery();
            
            while(rs.next()){
                Application app = new Application();
                app.setAppID(rs.getInt("application_id"));
                app.setJobID(rs.getInt("job_id"));
                app.setUserID(rs.getInt("user_id"));
                app.setAppDate(rs.getTimestamp("application_date"));
                app.setAppStatus(rs.getString("application_status"));
                app.setHoursWorked(rs.getDouble("hours_worked"));
                app.setVerificationStatus(rs.getString("verification_status"));
                list.add(app);
            }
        }catch (SQLException e){
            e.printStackTrace();
        }
        return list;
    }
    
}
