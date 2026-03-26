package com.example.etravel.destination.dto;

public record CityRequestDto(
        String name,
        String description,
        Long countryId) {}
