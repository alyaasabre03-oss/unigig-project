/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.UniGig.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author user
 */
public class DashboardStats implements Serializable {
    private static final long serialVersionUID = 1L;
    
    // Shared / Admin KPIs (A1)
    private double totalWagesEarned;
    private int totalUsers;
    private int totalJobs;
    private int totalApplications;
    
    // Employer KPIs (E1)
    private int activeJobs;
    private int pendingApplications;
    private int hiredStudents;
    private int hoursToVerify;
    
    // Student KPIs (S8)
    private int jobsHired;
    private double netEarnings;
    
    // Chart data series (insertion-ordered)
    private List<ChartData> hiresByPeriod = new ArrayList<>();
    private List<ChartData> topSkills = new ArrayList<>();
    private List<ChartData> applicationStatusCounts = new ArrayList<>();
    private List<ChartData> applicantsPerJob = new ArrayList<>();
    private List<ChartData> earningsByJob = new ArrayList<>();

    // Table rows
    private List<DashboardRow> recentItems = new ArrayList<>();
    
    public DashboardStats(){
    }
    
    public double getTotalWagesEarned() { 
        return totalWagesEarned; 
    }
    public void setTotalWagesEarned(double totalWagesEarned) { 
        this.totalWagesEarned = totalWagesEarned; 
    }

    public int getTotalUsers() { 
        return totalUsers; 
    }
    public void setTotalUsers(int totalUsers) { 
        this.totalUsers = totalUsers; 
    }

    public int getTotalJobs() { 
        return totalJobs; 
    }
    public void setTotalJobs(int totalJobs) { 
        this.totalJobs = totalJobs; 
    }

    public int getTotalApplications() { 
        return totalApplications; 
    }
    
    public void setTotalApplications(int totalApplications) { 
        this.totalApplications = totalApplications; 
    }

    public int getActiveJobs() { 
        return activeJobs; 
    }
    
    public void setActiveJobs(int activeJobs) { 
        this.activeJobs = activeJobs; 
    }

    public int getPendingApplications() { 
        return pendingApplications; 
    }
    
    public void setPendingApplications(int pendingApplications) { 
        this.pendingApplications = pendingApplications; 
    }

    public int getHiredStudents() { 
        return hiredStudents; 
    }
    
    public void setHiredStudents(int hiredStudents) { 
        this.hiredStudents = hiredStudents; 
    }

    public int getHoursToVerify() { 
        return hoursToVerify; 
    }
    
    public void setHoursToVerify(int hoursToVerify) { 
        this.hoursToVerify = hoursToVerify; 
    }

    public int getJobsHired() { 
        return jobsHired; 
    }
    
    public void setJobsHired(int jobsHired) { 
        this.jobsHired = jobsHired; 
    }

    public double getNetEarnings() { 
        return netEarnings; 
    }
    
    public void setNetEarnings(double netEarnings) { 
        this.netEarnings = netEarnings; 
    }

    public List<ChartData> getHiresByPeriod() { 
        return hiresByPeriod; 
    }
    public void setHiresByPeriod(List<ChartData> hiresByPeriod) { 
        this.hiresByPeriod = hiresByPeriod; 
    }

    public List<ChartData> getTopSkills() { 
        return topSkills; 
    }
    public void setTopSkills(List<ChartData> topSkills) { 
        this.topSkills = topSkills; 
    }

    public List<ChartData> getApplicationStatusCounts() {
        return applicationStatusCounts; 
    }
    public void setApplicationStatusCounts(List<ChartData> applicationStatusCounts) { 
        this.applicationStatusCounts = applicationStatusCounts; 
    }

    public List<ChartData> getApplicantsPerJob() { 
        return applicantsPerJob; 
    }
    public void setApplicantsPerJob(List<ChartData> applicantsPerJob) { 
        this.applicantsPerJob = applicantsPerJob;
    }

    public List<ChartData> getEarningsByJob() { 
        return earningsByJob; 
    }
    public void setEarningsByJob(List<ChartData> earningsByJob) { 
        this.earningsByJob = earningsByJob; 
    }

    public List<DashboardRow> getRecentItems() { 
        return recentItems; 
    }
        
    public void setRecentItems(List<DashboardRow> recentItems) { 
        this.recentItems = recentItems;
    } 
}