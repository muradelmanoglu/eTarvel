package com.example.etravel.business.dto;

import com.example.etravel.business.domain.EstablishmentType;


public record EstablishmentResponseDto(
        Long id,
        String name,
        String description,
        EstablishmentType type,
        String cityName,
        String imageUrl,
        Double latitude,
        Double longitude
) {}