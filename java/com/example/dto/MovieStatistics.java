package com.example.dto;

import com.example.model.MovieTable;

import java.time.LocalDate;
import java.time.LocalTime;

public class MovieStatistics extends MovieTable {
    private Double revenue;

    public MovieStatistics(Double revenue, Long id, String name, String movieType, LocalTime duration, LocalDate releaseDate, String description){
        super(id, name, movieType, duration, releaseDate, description);
        this.revenue = revenue;
    }

    public Double getRevenue() {
        return revenue;
    }

    public void setRevenue(Double revenue) {
        this.revenue = revenue;
    }
}
