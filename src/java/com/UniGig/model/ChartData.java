/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.UniGig.model;

import java.io.Serializable;
/**
 *
 * @author user
 */
public class ChartData implements Serializable{
    private static final long serialVersionUID = 1L;
    
    private String label;
    private double value;
    
    public ChartData(){
    }
    
    public ChartData(String label, double value){
        this.label = label;
        this.value = value;
    }
    
    public String getLabel(){
        return label;
    }
    public void setLabel(String label){
        this.label = label;
    }
    public double getValue(){
        return value;
    }
    public void setValue(double value){
        this.value = value;
    }
}
