package com.example.model;

import java.time.LocalDate;

public class StaffTable extends MemberTable{

    private String position;

    public StaffTable(Long id, String name, String username, String password, LocalDate birth, String address, String email, String phone, String role, String note, String position) {
        super(id, name, username, password, birth, address, email, phone, role, note);
        this.position = position;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }
}
