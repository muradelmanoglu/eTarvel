package com.example.etravel.business.dto;

import jakarta.validation.constraints.NotNull;
import java.time.LocalDate;

public record ContractRequestDto(
        @NotNull(message = "Biznes sahibinin ID-si mütləqdir")
        Long businessOwnerId,

        @NotNull(message = "Məkanın ID-si mütləqdir")
        Long establishmentId,

        @NotNull(message = "Komissiya faizi qeyd olunmalıdır")
        Double commissionPercentage,

        @NotNull(message = "Başlanğıc tarixi mütləqdir")
        LocalDate startDate,

        @NotNull(message = "Bitiş tarixi mütləqdir")
        LocalDate endDate
) {}