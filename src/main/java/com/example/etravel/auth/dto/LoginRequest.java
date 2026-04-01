package com.example.etravel.auth.dto;

public record LoginRequest(
        String email,
        String password
) {}
