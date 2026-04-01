package com.example.etravel.destination.dto;

public record CountryDto(
        Long id,
        String name,
        String isoCode,
        String currencyCode,
        String dominantLanguages
) {}
