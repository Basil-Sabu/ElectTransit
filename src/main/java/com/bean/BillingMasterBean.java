package com.bean;

public class BillingMasterBean {
    private int billingId;
    private int vehicleId;
    private double totalKm;
    private double ratePerKm;
    private double kmAmount;
    private double rentAmount;
    private double approvedExpense;
    private double totalDue;
    
    private double totalPaid;
    private double balance;

    private String status; // pending, partial, paid
    private String billingDate;

    // ------------ Getters & Setters ----------------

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

    public double getTotalKm() {
        return totalKm;
    }
    public void setTotalKm(double totalKm) {
        this.totalKm = totalKm;
    }

    public double getRatePerKm() {
        return ratePerKm;
    }
    public void setRatePerKm(double ratePerKm) {
        this.ratePerKm = ratePerKm;
    }

    public double getKmAmount() {
        return kmAmount;
    }
    public void setKmAmount(double kmAmount) {
        this.kmAmount = kmAmount;
    }

    public double getRentAmount() {
        return rentAmount;
    }
    public void setRentAmount(double rentAmount) {
        this.rentAmount = rentAmount;
    }

    public double getApprovedExpense() {
        return approvedExpense;
    }
    public void setApprovedExpense(double approvedExpense) {
        this.approvedExpense = approvedExpense;
    }

    public double getTotalDue() {
        return totalDue;
    }
    public void setTotalDue(double totalDue) {
        this.totalDue = totalDue;
    }

    public double getTotalPaid() {
        return totalPaid;
    }
    public void setTotalPaid(double totalPaid) {
        this.totalPaid = totalPaid;
    }

    public double getBalance() {
        return balance;
    }
    public void setBalance(double balance) {
        this.balance = balance;
    }

    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    public String getBillingDate() {
        return billingDate;
    }
    public void setBillingDate(String billingDate) {
        this.billingDate = billingDate;
    }
}
