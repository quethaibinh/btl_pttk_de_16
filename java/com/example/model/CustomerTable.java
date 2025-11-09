package com.example.model;

import java.time.LocalDate;

public class CustomerTable extends MemberTable {
    private String customerType;

    public CustomerTable(Long id, String name, String username, String password, LocalDate birth, String address,
            String email, String phone, String role, String note, String customerType) {
        super(id, name, username, password, birth, address, email, phone, role, note);
        this.customerType = customerType;
    }

    public String getCustomerType() {
        return customerType;
    }

    public void setCustomerType(String customerType) {
        this.customerType = customerType;
    }
}
