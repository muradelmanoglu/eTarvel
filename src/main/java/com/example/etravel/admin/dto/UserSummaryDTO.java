package com.example.etravel.admin.dto;

public record UserSummaryDTO(
        Long id,
        String firstName,
        String lastName,
        String email,
        String role,
        String phoneNumber
) {}