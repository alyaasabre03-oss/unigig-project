/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.UniGig.model;
import java.sql.Date;

public class Job {
    private int jobID;
    private int userID;
    private String jobTitle;
    private String desc;
    private String location;
    private String skills;
    private double hourlyRate;
    private Date start;
    private Date end;
    private Date appDeadline;
    private String jobStatus;

    public Job() {
    }

    public Job(int jobID, int userId, String jobTitle, String desc, String location, String skills, double hourlyRate, Date start, Date end, Date appDeadline, String jobStatus) {
        this.jobID = jobID;
        this.userID = userId;
        this.jobTitle = jobTitle;
        this.desc = desc;
        this.location = location;
        this.skills = skills;
        this.hourlyRate = hourlyRate;
        this.start = start;
        this.end = end;
        this.appDeadline = appDeadline;
        this.jobStatus = jobStatus;
    }

    public int getJobID() {
        return jobID;
    }

    public int getUserID() {
        return userID;
    }

    public String getJobTitle() {
        return jobTitle;
    }

    public String getDesc() {
        return desc;
    }

    public String getLocation() {
        return location;
    }

    public String getSkills() {
        return skills;
    }

    public double getHourlyRate() {
        return hourlyRate;
    }

    public Date getStart() {
        return start;
    }

    public Date getEnd() {
        return end;
    }

    public Date getAppDeadline() {
        return appDeadline;
    }

    public String getJobStatus() {
        return jobStatus;
    }

    public void setJobID(int jobID) {
        this.jobID = jobID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public void setJobTitle(String jobTitle) {
        this.jobTitle = jobTitle;
    }

    public void setDesc(String desc) {
        this.desc = desc;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public void setSkills(String skills) {
        this.skills = skills;
    }

    public void setHourlyRate(double hourlyRate) {
        this.hourlyRate = hourlyRate;
    }

    public void setStart(Date start) {
        this.start = start;
    }

    public void setEnd(Date end) {
        this.end = end;
    }

    public void setAppDeadline(Date appDeadline) {
        this.appDeadline = appDeadline;
    }

    public void setJobStatus(String jobStatus) {
        this.jobStatus = jobStatus;
    }
    
    
}
