package com.example.etravel.tour.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import java.time.LocalDate;

public record TourRequestDto(
        @NotBlank(message = "Turun adı boş ola bilməz")
        String title,

        String description,

        @NotNull(message = "Qiymət qeyd olunmalıdır")
        @Positive(message = "Qiymət müsbət rəqəm olmalıdır")
        Double price,

        @NotNull(message = "Başlanğıc tarixi mütləqdir")
        LocalDate startDate,

        @NotNull(message = "Bitiş tarixi mütləqdir")
        LocalDate endDate,

        @NotNull(message = "Şəhər ID-si mütləqdir")
        Long cityId,

        String imageUrl
) {}