package com.example.etravel.business.service;

import com.example.etravel.business.domain.EstablishmentType;
import com.example.etravel.business.dto.EstablishmentRequestDto;
import com.example.etravel.business.dto.EstablishmentResponseDto;

import java.util.List;

public interface EstablishmentService {
    EstablishmentResponseDto createEstablishment(EstablishmentRequestDto dto);

    List<EstablishmentResponseDto> getEstablishmentsByCity(Long cityId);

    // Sadecə Otelləri, və ya sadəcə Restoranları gətirmək üçün
    List<EstablishmentResponseDto> getEstablishmentsByCityAndCategory(Long cityId, EstablishmentType category);
}