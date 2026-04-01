package com.example.etravel.business.dto;

import java.time.LocalDate;

public record ContractResponseDto(
        Long id,
        String contractNumber,
        String ownerName,
        String establishmentName,
        Double commissionPercentage,
        LocalDate startDate,
        LocalDate endDate,
        Boolean isActive
) {}