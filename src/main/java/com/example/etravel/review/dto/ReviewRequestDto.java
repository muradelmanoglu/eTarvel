package com.example.etravel.review.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;

public record ReviewRequestDto(
        @NotNull(message = "Məkan ID-si mütləqdir")
        Long establishmentId,

        @NotNull(message = "Reytinq mütləqdir")
        @Min(value = 1, message = "Reytinq ən azı 1 olmalıdır")
        @Max(value = 5, message = "Reytinq ən çox 5 olmalıdır")
        Integer rating,

        String comment
) {}