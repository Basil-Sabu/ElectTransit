package com.bean;

public class PaymentPerKmBean {
    private int paymentId;
    private double paymentRate;
    private String paymentYear;   // store as String (YYYY-MM-DD)

    public int getPaymentId() {
        return paymentId;
    }
    public void setPaymentId(int paymentId) {
        this.paymentId = paymentId;
    }

    public double getPaymentRate() {
        return paymentRate;
    }
    public void setPaymentRate(double paymentRate) {
        this.paymentRate = paymentRate;
    }

    public String getPaymentYear() {
        return paymentYear;
    }
    public void setPaymentYear(String paymentYear) {
        this.paymentYear = paymentYear;
    }
}
