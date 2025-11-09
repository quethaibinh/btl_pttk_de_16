package com.example.dto;

import com.example.model.ScheduleMovieTable;

import java.nio.DoubleBuffer;
import java.time.LocalDate;
import java.time.LocalTime;

public class ScheduleMovieStatistics extends ScheduleMovieTable {

    private Double revenue;

    public ScheduleMovieStatistics(Double revenue, Long id, LocalDate date, LocalTime startTime, LocalTime endTime, Long screeningRoomTableId, Long movieTableId) {
        super(id, date, startTime, endTime, screeningRoomTableId, movieTableId);
        this.revenue = revenue;
    }

    public Double getRevenue() {
        return revenue;
    }

    public void setRevenue(Double revenue) {
        this.revenue = revenue;
    }
}
