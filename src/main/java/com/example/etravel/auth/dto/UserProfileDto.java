package com.example.etravel.auth.dto;

public record UserProfileDto(
        String firstName,
        String lastName,
        String email,
        String phoneNumber
) {}
