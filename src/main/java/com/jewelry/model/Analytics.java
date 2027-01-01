package com.jewelry.model;

public class Analytics {

    private int totalCustomers;
    private int totalOrders;
    private int pendingOrders;

    private double totalRevenue;
    private double totalWeight;

    private double monthlyRevenue;
    private double monthlyWeight;

    private double yearlyRevenue;
    private double yearlyWeight;

    private String topItem;
    private int topItemCount;

    private String topMetal;
    private int topMetalCount;

    public int getTotalCustomers() {
        return totalCustomers;
    }

    public void setTotalCustomers(int totalCustomers) {
        this.totalCustomers = totalCustomers;
    }

    public int getTotalOrders() {
        return totalOrders;
    }

    public void setTotalOrders(int totalOrders) {
        this.totalOrders = totalOrders;
    }

    public int getPendingOrders() {
        return pendingOrders;
    }

    public void setPendingOrders(int pendingOrders) {
        this.pendingOrders = pendingOrders;
    }

    public double getTotalRevenue() {
        return totalRevenue;
    }

    public void setTotalRevenue(double totalRevenue) {
        this.totalRevenue = totalRevenue;
    }

    public double getTotalWeight() {
        return totalWeight;
    }

    public void setTotalWeight(double totalWeight) {
        this.totalWeight = totalWeight;
    }

    public double getMonthlyRevenue() {
        return monthlyRevenue;
    }

    public void setMonthlyRevenue(double monthlyRevenue) {
        this.monthlyRevenue = monthlyRevenue;
    }

    public double getMonthlyWeight() {
        return monthlyWeight;
    }

    public void setMonthlyWeight(double monthlyWeight) {
        this.monthlyWeight = monthlyWeight;
    }

    public double getYearlyRevenue() {
        return yearlyRevenue;
    }

    public void setYearlyRevenue(double yearlyRevenue) {
        this.yearlyRevenue = yearlyRevenue;
    }

    public double getYearlyWeight() {
        return yearlyWeight;
    }

    public void setYearlyWeight(double yearlyWeight) {
        this.yearlyWeight = yearlyWeight;
    }

    public String getTopItem() {
        return topItem;
    }

    public void setTopItem(String topItem) {
        this.topItem = topItem;
    }

    public int getTopItemCount() {
        return topItemCount;
    }

    public void setTopItemCount(int topItemCount) {
        this.topItemCount = topItemCount;
    }

    public String getTopMetal() {
        return topMetal;
    }

    public void setTopMetal(String topMetal) {
        this.topMetal = topMetal;
    }

    public int getTopMetalCount() {
        return topMetalCount;
    }

    public void setTopMetalCount(int topMetalCount) {
        this.topMetalCount = topMetalCount;
    }
}