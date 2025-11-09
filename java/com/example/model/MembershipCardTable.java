package com.example.model;

import java.time.LocalDate;

public class MembershipCardTable {
    private Long id;
    private Long customerTableId;
    private String name;
    private String phone;
    private String email;
    private String address;
    private String cardNumber;
    private String cardType;
    private LocalDate registerDate;
    private LocalDate expiryDate; // ngay het han the
    private Double rewardPoint;
    private String status;

    public MembershipCardTable() {
    }

    public MembershipCardTable(Long id, Long customerTableId, String name, String phone, String email, String address, String cardNumber, LocalDate registerDate, String cardType, LocalDate expiryDate, Double rewardPoint, String status) {
        this.id = id;
        this.customerTableId = customerTableId;
        this.name = name;
        this.phone = phone;
        this.email = email;
        this.address = address;
        this.cardNumber = cardNumber;
        this.registerDate = registerDate;
        this.cardType = cardType;
        this.expiryDate = expiryDate;
        this.rewardPoint = rewardPoint;
        this.status = status;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getCustomerTableId() {
        return customerTableId;
    }

    public void setCustomerTableId(Long customerTableId) {
        this.customerTableId = customerTableId;
    }

    public String getCardNumber() {
        return cardNumber;
    }

    public void setCardNumber(String cardNumber) {
        this.cardNumber = cardNumber;
    }

    public String getCardType() {
        return cardType;
    }

    public void setCardType(String cardType) {
        this.cardType = cardType;
    }

    public LocalDate getRegisterDate() {
        return registerDate;
    }

    public void setRegisterDate(LocalDate registerDate) {
        this.registerDate = registerDate;
    }

    public LocalDate getExpiryDate() {
        return expiryDate;
    }

    public void setExpiryDate(LocalDate expiryDate) {
        this.expiryDate = expiryDate;
    }

    public Double getRewardPoint() {
        return rewardPoint;
    }

    public void setRewardPoint(Double rewardPoint) {
        this.rewardPoint = rewardPoint;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
