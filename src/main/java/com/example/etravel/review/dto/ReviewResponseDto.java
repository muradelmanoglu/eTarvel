package com.example.etravel.review.dto;

import java.time.LocalDateTime;

public record ReviewResponseDto(
        Long id,
        Integer rating,
        String comment,
        String userFullName,
        String establishmentName,
        LocalDateTime createdAt
) {}