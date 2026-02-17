package com.epayment.model;

import java.sql.Timestamp;

public class Payment {
    private int id;
    private String studentId;
    private double amount;
    private String paymentType;
    private String paymentMethod; // NEW: MTN, BK, etc.
    private String transactionRef; // NEW: TXN-12345
    private String status;
    private Timestamp dateCreated;

    // Constructor 1: For Saving (No ID, Date, or Status yet)
    public Payment(String studentId, double amount, String paymentType, String paymentMethod, String transactionRef) {
        this.studentId = studentId;
        this.amount = amount;
        this.paymentType = paymentType;
        this.paymentMethod = paymentMethod;
        this.transactionRef = transactionRef;
        this.status = "PENDING";
    }

    // Constructor 2: For Reading (Full Data)
    public Payment(int id, String studentId, double amount, String paymentType, String paymentMethod, String transactionRef, String status, Timestamp dateCreated) {
        this.id = id;
        this.studentId = studentId;
        this.amount = amount;
        this.paymentType = paymentType;
        this.paymentMethod = paymentMethod;
        this.transactionRef = transactionRef;
        this.status = status;
        this.dateCreated = dateCreated;
    }

    // Getters
    public int getId() { return id; }
    public String getStudentId() { return studentId; }
    public double getAmount() { return amount; }
    public String getPaymentType() { return paymentType; }
    public String getPaymentMethod() { return paymentMethod; }
    public String getTransactionRef() { return transactionRef; }
    public String getStatus() { return status; }
    public Timestamp getDateCreated() { return dateCreated; }
}