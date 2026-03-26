package com.example.etravel.destination.dto;

import java.util.List;

public record CityResponseDto(
        Long id,
        String name,
        String description,
        String countryName,
        List<String> dominantLanguage) {}
