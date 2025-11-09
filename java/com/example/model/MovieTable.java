package com.example.model;

import java.time.LocalDate;
import java.time.LocalTime;

public class MovieTable {

    private Long id;
    private String name;
    private String movieType;
    private LocalTime duration;
    private LocalDate releaseDate;
    private String description;

    public MovieTable(Long id, String name, String movieType, LocalTime duration, LocalDate releaseDate, String description) {
        this.id = id;
        this.name = name;
        this.movieType = movieType;
        this.duration = duration;
        this.releaseDate = releaseDate;
        this.description = description;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getMovieType() {
        return movieType;
    }

    public void setMovieType(String movieType) {
        this.movieType = movieType;
    }

    public LocalTime getDuration() {
        return duration;
    }

    public void setDuration(LocalTime duration) {
        this.duration = duration;
    }

    public LocalDate getReleaseDate() {
        return releaseDate;
    }

    public void setReleaseDate(LocalDate releaseDate) {
        this.releaseDate = releaseDate;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
