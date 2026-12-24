/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.UniGig.model;


import java.io.Serializable;
import java.sql.Timestamp;
/**
 *
 * @author user
 */
public class DashboardRow implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private int applicationID;
    private String fullName;
    private String jobTitle;
    private String employerName;
    private double hourlyRate;
    private String applicationStatus;
    private Timestamp applicationDate;
    private double hoursWorked;
    private String verificationStatus;
    
    public DashboardRow(){
    }
    
    public int getApplicationID(){
        return applicationID;
    }
    public void setApplicationID(int applicationID){
        this.applicationID = applicationID;
    }
    public String getFullName(){
        return fullName;
    }
    public void setJobTitle(String jobTitle){
        this.jobTitle = jobTitle;
    }
    public String getEmployerName(){
        return employerName;
    }
    public void setEmployerName(String employerName){
        this.employerName = employerName;
    }
    public double getHourlyRate(){
        return hourlyRate;
    }
    public void setHourlyRate(double hourlyRate){
        this.hourlyRate = hourlyRate;
    }
    public String getApplicationStatus() {
        return applicationStatus;
    }
    public void setApplicationStatus(String applicationStatus){
        this.applicationStatus = applicationStatus;
    }
    public Timestamp getApplicationDate() { 
        return applicationDate; 
    }
    public void setApplicationDate(Timestamp applicationDate) { 
        this.applicationDate = applicationDate; 
    }
    public double getHoursWorked() { 
        return hoursWorked; 
    }  
    public void setHoursWorked(double hoursWorked) { 
        this.hoursWorked = hoursWorked; 
    }
    public String getVerificationStatus() { 
        return verificationStatus; 
    }
    public void setVerificationStatus(String verificationStatus) { 
        this.verificationStatus = verificationStatus; 
    }
}
