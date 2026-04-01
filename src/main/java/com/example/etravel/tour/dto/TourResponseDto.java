package com.example.etravel.tour.dto;

import java.time.LocalDate;

public record TourResponseDto(
        Long id,
        String title,
        String description,
        Double price,
        LocalDate startDate,
        LocalDate endDate,
        String cityName,
        String imageUrl
) {}