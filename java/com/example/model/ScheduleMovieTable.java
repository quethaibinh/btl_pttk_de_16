package com.example.model;

import java.time.LocalDate;
import java.time.LocalTime;

public class ScheduleMovieTable {

    private Long id;
    private LocalDate showDate;
    private LocalTime startTime;
    private LocalTime endTime;
    private Long screeningRoomTableId;
    private Long movieTableId;

    public ScheduleMovieTable(Long id, LocalDate date, LocalTime startTime, LocalTime endTime, Long screeningRoomTableId, Long movieTableId) {
        this.id = id;
        this.showDate = date;
        this.startTime = startTime;
        this.endTime = endTime;
        this.screeningRoomTableId = screeningRoomTableId;
        this.movieTableId = movieTableId;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public LocalDate getDate() {
        return showDate;
    }

    public void setDate(LocalDate date) {
        this.showDate = date;
    }

    public LocalTime getStartTime() {
        return startTime;
    }

    public void setStartTime(LocalTime startTime) {
        this.startTime = startTime;
    }

    public LocalTime getEndTime() {
        return endTime;
    }

    public void setEndTime(LocalTime endTime) {
        this.endTime = endTime;
    }

    public Long getScreeningRoomTableId() {
        return screeningRoomTableId;
    }

    public void setScreeningRoomTableId(Long screeningRoomTableId) {
        this.screeningRoomTableId = screeningRoomTableId;
    }

    public Long getMovieTableId() {
        return movieTableId;
    }

    public void setMovieTableId(Long movieTableId) {
        this.movieTableId = movieTableId;
    }
}
