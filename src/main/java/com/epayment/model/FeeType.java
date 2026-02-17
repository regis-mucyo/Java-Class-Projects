package com.epayment.model;

public class FeeType {
    private int id;
    private String feeName;
    private double amount; // New Field for price

    public FeeType(int id, String feeName, double amount) {
        this.id = id;
        this.feeName = feeName;
        this.amount = amount;
    }

    public int getId() { return id; }
    public String getFeeName() { return feeName; }
    public double getAmount() { return amount; }
}