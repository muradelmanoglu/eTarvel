package com.example.etravel.business.dto;

import com.example.etravel.business.domain.EstablishmentType;

public record EstablishmentRequestDto(
        String name,
        String description,
        EstablishmentType type,
        String cityName,
        String imageUrl,
        Double latitude,
        Double longitude,
        Double pricePerDay
) {}