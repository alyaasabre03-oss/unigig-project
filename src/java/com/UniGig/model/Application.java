/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.UniGig.model;
import java.sql.Timestamp;

public class Application {
    private int appID;
    private int jobID;
    private int userID;
    private Timestamp appDate;
    private String appStatus;
    private double hoursWorked;
    private String verificationStatus;

    public Application() {
    }

    public Application(int appID, int jobID, int userID, Timestamp appDate, String appStatus, double hoursWorked, String verificationStatus) {
        this.appID = appID;
        this.jobID = jobID;
        this.userID = userID;
        this.appDate = appDate;
        this.appStatus = appStatus;
        this.hoursWorked = hoursWorked;
        this.verificationStatus = verificationStatus;
    }

    public int getAppID() {
        return appID;
    }

    public int getJobID() {
        return jobID;
    }

    public int getUserID() {
        return userID;
    }

    public Timestamp getAppDate() {
        return appDate;
    }

    public String getAppStatus() {
        return appStatus;
    }

    public double getHoursWorked() {
        return hoursWorked;
    }

    public String getVerificationStatus() {
        return verificationStatus;
    }

    public void setAppID(int appID) {
        this.appID = appID;
    }

    public void setJobID(int jobID) {
        this.jobID = jobID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public void setAppDate(Timestamp appDate) {
        this.appDate = appDate;
    }

    public void setAppStatus(String appStatus) {
        this.appStatus = appStatus;
    }

    public void setHoursWorked(double hoursWorked) {
        this.hoursWorked = hoursWorked;
    }

    public void setVerificationStatus(String verificationStatus) {
        this.verificationStatus = verificationStatus;
    }
    
    
}
