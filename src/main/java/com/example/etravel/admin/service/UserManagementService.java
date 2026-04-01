package com.example.etravel.admin.service;

import com.example.etravel.admin.dto.UserSummaryDTO;

import java.util.List;

public interface UserManagementService {
    List<UserSummaryDTO> getAllUsers();
    void deleteUser(Long userId);
    void changeUserRole(Long userId, String newRole);
}