package com.example.etravel.catalog.weather.dto;

public record WeatherDto(
        String cityName,
        Double temperature,
        String condition,
        Integer humidity
) {}