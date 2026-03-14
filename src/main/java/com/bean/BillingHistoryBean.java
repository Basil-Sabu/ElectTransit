package com.bean;

public class BillingHistoryBean {
    private int historyId;
    private int billingId;
    private int vehicleId;
    private double paidAmount;
    private String paidDate;
   

    // ------------ Getters & Setters ----------------

    public int getHistoryId() {
        return historyId;
    }
    public void setHistoryId(int historyId) {
        this.historyId = historyId;
    }

    public int getBillingId() {
        return billingId;
    }
    public void setBillingId(int billingId) {
        this.billingId = billingId;
    }

    public int getVehicleId() {
        return vehicleId;
    }
    public void setVehicleId(int vehicleId) {
        this.vehicleId = vehicleId;
    }

    public double getPaidAmount() {
        return paidAmount;
    }
    public void setPaidAmount(double paidAmount) {
        this.paidAmount = paidAmount;
    }

    public String getPaidDate() {
        return paidDate;
    }
    public void setPaidDate(String paidDate) {
        this.paidDate = paidDate;
    }

    
}
