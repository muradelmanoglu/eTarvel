package com.example.etravel.auth.service;

import com.example.etravel.auth.dto.UserProfileDto;

public interface UserService {
    UserProfileDto getUserProfile(String email);
    UserProfileDto updateUserProfile(String email, UserProfileDto dto);
}