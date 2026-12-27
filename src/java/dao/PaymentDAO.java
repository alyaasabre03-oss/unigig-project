/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;
import java.sql.*;
import java.util.*;
import com.UniGig.model.Payment;
import util.DBConnection;

public class PaymentDAO {
    //calculate and save payment record
    public String addPayment(Payment payment){
        Connection con = null;
        PreparedStatement stmt = null;
        
        try{
            double totalHours = payment.getTotalHours();
            double hourlyRate = payment.getHourlyRate();
            double grossAmount = totalHours * hourlyRate;
            double processingFee = grossAmount * 0.05;
            double netAmount = grossAmount - processingFee;
            
            con = DBConnection.createConnection();
            String sql = "INSERT INTO payment (application_id, total_hours, hourly_rate, gross_amount, processing_fee, net_amount, payment_status)" + "Values (?, ?, ?, ?, ?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, payment.getAppID());
            stmt.setDouble(2, totalHours);
            stmt.setDouble(3, hourlyRate);
            stmt.setDouble(4, grossAmount);
            stmt.setDouble(5, processingFee);
            stmt.setDouble(6, netAmount);
            stmt.setString(7, payment.getPaymentStatus());
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return "Failed to save payment";
    }
    //update payment status
    public String updatePaymentStatus(int paymentID, String status){
        Connection con = null;
        PreparedStatement stmt = null;
        
        try{
            con = DBConnection.createConnection();
            String sql = "UPDATE payment SET payment_status = ? WHERE payment_id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, status);
            stmt.setInt(2, paymentID);
            
            int i = stmt.executeUpdate();
            if(i != 0){
                return "SUCCESS";
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return "Failed to update payment status";
    }
    //get all payment record (dashboard)
    public List<Payment> getAllPayment(){
        List<Payment> list = new ArrayList<>();
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;
        
        try{
            con = DBConnection.createConnection();
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM payment ORDER BY payment_date DESC");
            
            while(rs.next()){
                Payment p = new Payment();
                p.setPaymentID(rs.getInt("payment_id"));
                p.setAppID(rs.getInt("application_id"));
                p.setTotalHours(rs.getDouble("total_hours"));
                p.setHourlyRate(rs.getDouble("hourly_rate"));
                p.setGrossAmount(rs.getDouble("gross_amount"));
                p.setProcessingFee(rs.getDouble("processing_fee"));
                p.setNetAmount(rs.getDouble("net_amount"));
                p.setPaymentStatus(rs.getString("payment_status"));
                p.setPaymentDate(rs.getTimestamp("payment_date"));
                list.add(p);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return list;
    }
    //total wages earned(dashboard)
    public double getTotalWagesEarned(){
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;
        
        try{
            con = DBConnection.createConnection();
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT SUM(net_amount) AS total FROM payment WHERE payment_status = 'PAID'");
            
            if(rs.next()){
                return rs.getDouble("total");
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return 0.0;
    }   
    //count total pending payments
     public int getPendingCount(){
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;

        try {
            con = DBConnection.createConnection();
            String sql = "SELECT COUNT(*) FROM payment WHERE payment_status = 'PENDING'";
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
    //total pending paymnet amount //ni optional kalau taknak pakai can delete xoxo
      public double getTotalPendingAmount(){
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            con = DBConnection.createConnection();
            String sql = "SELECT COALESCE(SUM(net_amount), 0) AS total FROM payment WHERE payment_status = 'PENDING'";
            stmt = con.prepareStatement(sql);
            rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getDouble("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return 0.0;
    }
    
}
