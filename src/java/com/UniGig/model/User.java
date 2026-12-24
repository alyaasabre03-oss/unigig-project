/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.UniGig.model;
import java.sql.Timestamp;

public class User {
    private int userID;
    private String fullName;
    private String email;
    private String studNum;
    private String pass;
    private String PhoneNum;
    private String role;
    private Timestamp createdAt;

    public User() {
    }

    public User(int userID, String fullName, String email, String studNum, String pass, String PhoneNum, String role, Timestamp createdAt) {
        this.userID = userID;
        this.fullName = fullName;
        this.email = email;
        this.studNum = studNum;
        this.pass = pass;
        this.PhoneNum = PhoneNum;
        this.role = role;
        this.createdAt = createdAt;
    }

    public int getUserID() {
        return userID;
    }

    public String getFullName() {
        return fullName;
    }

    public String getEmail() {
        return email;
    }

    public String getStudNum() {
        return studNum;
    }

    public String getPass() {
        return pass;
    }

    public String getPhoneNum() {
        return PhoneNum;
    }

    public String getRole() {
        return role;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setStudNum(String studNum) {
        this.studNum = studNum;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }

    public void setPhoneNum(String PhoneNum) {
        this.PhoneNum = PhoneNum;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    
}
