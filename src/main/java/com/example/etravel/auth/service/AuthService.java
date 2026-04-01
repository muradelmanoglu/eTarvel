package com.example.etravel.auth.service;

import com.example.etravel.auth.dto.AuthResponse;
import com.example.etravel.auth.dto.LoginRequest;
import com.example.etravel.auth.dto.RegisterRequest;

public interface AuthService {
    AuthResponse register(RegisterRequest request);
    AuthResponse authenticate(LoginRequest request);
}