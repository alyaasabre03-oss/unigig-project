/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import com.UniGig.model.ChartData;
import com.UniGig.model.DashboardRow;
import com.UniGig.model.DashboardStats;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Set;
import util.DBConnection;

/**
 *
 * @author user
 */
public class DashboardDAO {
    public DashboardStats getAdminDashboard(){
        DashboardStats stats = new DashboardStats();

        try (Connection con = DBConnection.createConnection()){
            if(con == null){
                return stats;
            }
            stats.setTotalWagesEarned(queryDouble(con, "SELECT COALESCE(SUM(net_amount), 0) FROM payment WHERE UPPER(payment_status) = 'PAID'"));
            stats.setTotalUsers(queryInt(con, "SELECT COUNT(*) FROM users"));
            stats.setTotalJobs(queryInt(con, "SELECT COUNT(*) FROM job"));
            stats.setTotalApplications(queryInt(con, "SELECT COUNT(*) FROM application"));

            stats.setApplicationStatusCounts(queryChartData(con, "SELECT UPPER(application_status) AS lbl, COUNT(*) AS cnt " + "FROM application GROUP BY UPPER(application_status) ORDER BY cnt DESC"));
            stats.setHiresByPeriod(queryChartData(con, "SELECT DATE_FORMAT(application_date, '%Y-W%u') AS lbl, COUNT(*) AS cnt "
                    + "FROM application "
                    + "WHERE UPPER(application_status) = 'HIRED' AND application_date IS NOT NULL "
                    + "GROUP BY DATE_FORMAT(application_date, '%Y-W%u') "
                    + "ORDER BY cnt DESC, lbl ASC LIMIT 8"));
            stats.setTopSkills(queryTopSkills(con, 6));
            String recentSql = "SELECT u.full_name, j.job_title, emp.full_name AS employer_name" + "a.application_status, a.application_date" + "FROM application a" + "JOIN users u ON a.user_id = u.user_id" + "JOIN job j ON a.job_id = j.job_id" + "LEFT JOIN users emp ON j.user_id = emp.user_id" + "ORDER BY a.application_data DESC LIMIT 5";
            try(PreparedStatement ps = con.prepareStatement(recentSql);
                    ResultSet rs = ps.executeQuery()){
                while(rs.next()){
                    DashboardRow row = new DashboardRow();
                    row.setFullName(rs.getString("full_name"));
                    row.setJobTitle(rs.getString("job_title"));
                    row.setEmployerName(rs.getString("employer_name"));
                    row.setApplicationData(rs.getString("application_status"));
                    row.setApplicationData(rs.getTimestamp("application_date"));
                    stats.getRecentItems().add(row);
                }
            }
        } catch (SQLException e){
            e.printStackTrace();
        }
        return stats;
    }

