package com.example.etravel.destination.dto;

public record MonumentDto(
        Long id,
        String name,
        String history,
        String type,
        String cityName,
        String imageUrl,
        Double latitude,
        Double longitude) {}
