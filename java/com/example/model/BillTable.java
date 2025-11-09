package com.example.model;

import java.time.LocalDate;

public class BillTable {

    private int id;
    private double totalAmount;
    private LocalDate createdDate;
    private String status;
    private int ticketSellerTableId;
    private int customerTableId;

    public BillTable(int id, LocalDate createdDate, double totalAmount, String status, int ticketSellerTableId, int customerTableId) {
        this.id = id;
        this.createdDate = createdDate;
        this.totalAmount = totalAmount;
        this.status = status;
        this.ticketSellerTableId = ticketSellerTableId;
        this.customerTableId = customerTableId;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public LocalDate getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(LocalDate createdDate) {
        this.createdDate = createdDate;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getTicketSellerTableId() {
        return ticketSellerTableId;
    }

    public void setTicketSellerTableId(int ticketSellerTableId) {
        this.ticketSellerTableId = ticketSellerTableId;
    }

    public int getCustomerTableId() {
        return customerTableId;
    }

    public void setCustomerTableId(int customerTableId) {
        this.customerTableId = customerTableId;
    }
}
