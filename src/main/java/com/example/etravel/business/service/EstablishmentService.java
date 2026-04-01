package com.example.etravel.business.service;

import com.example.etravel.business.domain.EstablishmentType;
import com.example.etravel.business.dto.EstablishmentRequestDto;
import com.example.etravel.business.dto.EstablishmentResponseDto;
import java.util.List;

public interface EstablishmentService {
    List<EstablishmentResponseDto> getEstablishmentsByCity(Long cityId);
    EstablishmentResponseDto getEstablishmentById(Long id); // YENİ
    List<EstablishmentResponseDto> getEstablishmentsByCityAndCategory(Long cityId, EstablishmentType category);
    EstablishmentResponseDto createEstablishment(EstablishmentRequestDto dto, String email);
}