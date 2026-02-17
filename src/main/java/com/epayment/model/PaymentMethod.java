package com.epayment.model;

public class PaymentMethod {
    private int id;
    private String methodName;
    private String accountNumber;

    public PaymentMethod(int id, String methodName, String accountNumber) {
        this.id = id;
        this.methodName = methodName;
        this.accountNumber = accountNumber;
    }

    public int getId() { return id; }
    public String getMethodName() { return methodName; }
    public String getAccountNumber() { return accountNumber; }
}