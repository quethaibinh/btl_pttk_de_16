package com.example.model;

import java.time.LocalDate;

public class TicketSellerTable extends StaffTable{
    public TicketSellerTable(Long id, String name, String username, String password, LocalDate birth, String address, String email, String phone, String role, String note, String position) {
        super(id, name, username, password, birth, address, email, phone, role, note, position);
    }
}
