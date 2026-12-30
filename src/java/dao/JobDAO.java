/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;
import com.UniGig.model.Job;
import java.sql.*;
import java.util.*;
import util.DBConnection;

public class JobDAO {
    //staff create new job
    public String addJob(Job job){
        Connection con = null;
        PreparedStatement stmt = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "INSERT INTO job (user_id, job_title, description, location, required_skill, hourly_rate, start_date, end_date, application_deadline, job_status)" + " VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, job.getUserID());
            stmt.setString(2, job.getJobTitle());
            stmt.setString(3, job.getDesc());
            stmt.setString(4, job.getLocation());
            stmt.setString(5, job.getSkills());
            stmt.setDouble(6, job.getHourlyRate());
            stmt.setDate(7, job.getStart());
            stmt.setDate(8, job.getEnd());
            stmt.setDate(9, job.getAppDeadline());
            stmt.setString(10, job.getJobStatus());
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
            }
            
        }catch (SQLException e){
            e.printStackTrace();
        }
        return "Failed to add job";
    }
    //show all active job for student (dashboard)
    public List<Job> getAllActiveJobs(){
        List<Job> list = new ArrayList<>();
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;
        
        try{
            con = DBConnection.createConnection();
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM job WHERE job_status = 'ACTIVE' ORDER BY job_id DESC");
            
            while(rs.next()){
                Job job = new Job();
                job.setJobID(rs.getInt("job_id"));
                job.setUserID(rs.getInt("user_id"));
                job.setJobTitle(rs.getString("job_title"));
                job.setDesc(rs.getString("description"));
                job.setLocation(rs.getString("location"));
                job.setSkills(rs.getString("required_skill"));
                job.setHourlyRate(rs.getDouble("hourly_rate"));
                job.setStart(rs.getDate("start_date"));
                job.setEnd(rs.getDate("End_date"));
                job.setAppDeadline(rs.getDate("application_deadline"));
                job.setJobStatus(rs.getString("job_status"));
                list.add(job);
            }
        }catch (SQLException e){
            e.printStackTrace();
        }
        return list;
    }
    
    // Load a single job by ID (for jobDetails.jsp)
    public Job getJobById(int jobID) {
        Job job = null;
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            con = DBConnection.createConnection();
            if (con == null) {
                throw new IllegalStateException(
                    "DBConnection.createConnection() returned null."
                );
            }
            stmt = con.prepareStatement("SELECT * FROM job WHERE job_id = ?");
            stmt.setInt(1, jobID);
            rs = stmt.executeQuery();

            if (rs.next()) {
                job = new Job();
                job.setJobID(rs.getInt("job_id"));
                job.setUserID(rs.getInt("user_id"));
                job.setJobTitle(rs.getString("job_title"));
                job.setDesc(rs.getString("description"));
                job.setLocation(rs.getString("location"));
                job.setSkills(rs.getString("required_skill"));
                job.setHourlyRate(rs.getDouble("hourly_rate"));
                job.setStart(rs.getDate("start_date"));
                job.setEnd(rs.getDate("end_date"));
                job.setAppDeadline(rs.getDate("application_deadline"));
                job.setJobStatus(rs.getString("job_status"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return job;
    }
    
    //admin delete expired job
    public String deleteJob(int jobID){
        Connection con= null;
        PreparedStatement stmt = null;
        
        try{
            con = DBConnection.createConnection();
            stmt = con.prepareStatement("DELETE FROM job WHERE job_id = ?");
            stmt.setInt(1, jobID);
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return "Failed to delete job";
    }
    //count total active jobs
     public int getActiveJobsCount(){
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
<<<<<<< HEAD

        StringBuilder sql = new StringBuilder("SELECT * FROM job WHERE job_status = 'ACTIVE'");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (LOWER(job_title) LIKE ? OR LOWER(description) LIKE ? OR LOWER(location) LIKE ? OR LOWER(required_skill) LIKE ?)");
            String like = "%" + keyword.trim().toLowerCase() + "%";
            params.add(like);
            params.add(like);
            params.add(like);
            params.add(like);
        }

        if (location != null && !location.trim().isEmpty()) {
            sql.append(" AND location = ?");
            params.add(location.trim());
        }

        if (skill != null && !skill.trim().isEmpty()) {
            sql.append(" AND required_skill = ?");
            params.add(skill.trim());
        }

        if (minRate > 0) {
            sql.append(" AND hourly_rate >= ?");
            params.add(Double.valueOf(minRate));
        }

        sql.append(" ORDER BY job_id DESC");
=======
        int total = 0;
>>>>>>> 3a17bc4edfaa07fb1e5da0c5f00491fb58a2c2cb

        try {
            con = DBConnection.createConnection();
            String sql = "SELECT COUNT(*) FROM job WHERE job_status = 'ACTIVE'";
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
    
    
}
