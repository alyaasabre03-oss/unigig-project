/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.UniGig.model;
import java.sql.Timestamp;

public class Payment {
    private int paymentID;
    private int appID;
    private double totalHours;
    private double hourlyRate;
    private double grossAmount;
    private double processingFee;
    private double netAmount;
    private String paymentStatus;
    private Timestamp paymentDate;

    public Payment() {
    }

    public Payment(int paymentID, int appID, double totalHours, double hourlyRate, double grossAmount, double processingFee, double netAmount, String paymentStatus, Timestamp paymentDate) {
        this.paymentID = paymentID;
        this.appID = appID;
        this.totalHours = totalHours;
        this.hourlyRate = hourlyRate;
        this.grossAmount = grossAmount;
        this.processingFee = processingFee;
        this.netAmount = netAmount;
        this.paymentStatus = paymentStatus;
        this.paymentDate = paymentDate;
    }

    public int getPaymentID() {
        return paymentID;
    }

    public int getAppID() {
        return appID;
    }

    public double getTotalHours() {
        return totalHours;
    }

    public double getHourlyRate() {
        return hourlyRate;
    }

    public double getGrossAmount() {
        return grossAmount;
    }

    public double getProcessingFee() {
        return processingFee;
    }

    public double getNetAmount() {
        return netAmount;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public Timestamp getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentID(int paymentID) {
        this.paymentID = paymentID;
    }

    public void setAppID(int appID) {
        this.appID = appID;
    }

    public void setTotalHours(double totalHours) {
        this.totalHours = totalHours;
    }

    public void setHourlyRate(double hourlyRate) {
        this.hourlyRate = hourlyRate;
    }

    public void setGrossAmount(double grossAmount) {
        this.grossAmount = grossAmount;
    }

    public void setProcessingFee(double processingFee) {
        this.processingFee = processingFee;
    }

    public void setNetAmount(double netAmount) {
        this.netAmount = netAmount;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public void setPaymentDate(Timestamp paymentDate) {
        this.paymentDate = paymentDate;
    }
    
}
