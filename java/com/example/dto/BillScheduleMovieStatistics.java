package com.example.dto;

import com.example.model.BillTable;

import java.time.LocalDate;

public class BillScheduleMovieStatistics extends BillTable {

    private Long scheduleId;
    private int totalTicketOfBillForSchedule;
    private Double totalAmountOfBillForSchedule;

    public BillScheduleMovieStatistics(int id, LocalDate createdDate, double totalAmount, String status, int ticketSellerTableId, int customerTableId, Long scheduleId, int totalTicketOfBillForSchedule, Double totalAmountOfBillForSchedule) {
        super(id, createdDate, totalAmount, status, ticketSellerTableId, customerTableId);
        this.scheduleId = scheduleId;
        this.totalTicketOfBillForSchedule = totalTicketOfBillForSchedule;
        this.totalAmountOfBillForSchedule = totalAmountOfBillForSchedule;
    }

    public Long getScheduleId() {
        return scheduleId;
    }

    public void setScheduleId(Long scheduleId) {
        this.scheduleId = scheduleId;
    }

    public int getTotalTicketOfBillForSchedule() {
        return totalTicketOfBillForSchedule;
    }

    public void setTotalTicketOfBillForSchedule(int totalTicketOfBillForSchedule) {
        this.totalTicketOfBillForSchedule = totalTicketOfBillForSchedule;
    }

    public Double getTotalAmountOfBillForSchedule() {
        return totalAmountOfBillForSchedule;
    }

    public void setTotalAmountOfBillForSchedule(Double totalAmountOfBillForSchedule) {
        this.totalAmountOfBillForSchedule = totalAmountOfBillForSchedule;
    }
}
