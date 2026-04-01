package com.example.etravel.admin.api;

import com.example.etravel.admin.dto.RevenueReportDTO;
import com.example.etravel.admin.dto.UserSummaryDTO;
import com.example.etravel.admin.service.SystemReportService;
import com.example.etravel.admin.service.UserManagementService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/admin")
@RequiredArgsConstructor
public class AdminDashboardController {

    private final SystemReportService systemReportService;
    private final UserManagementService userManagementService;

    @GetMapping("/report")
    public ResponseEntity<RevenueReportDTO> getSystemReport() {
        return ResponseEntity.ok(systemReportService.getGeneralReport());
    }

    @GetMapping("/users")
    public ResponseEntity<List<UserSummaryDTO>> getAllUsers() {
        return ResponseEntity.ok(userManagementService.getAllUsers());
    }

    @DeleteMapping("/users/{userId}")
    public ResponseEntity<Void> deleteUser(@PathVariable Long userId) {
        userManagementService.deleteUser(userId);
        return ResponseEntity.noContent().build();
    }

    @PatchMapping("/users/{userId}/role")
    public ResponseEntity<Void> changeUserRole(@PathVariable Long userId, @RequestParam String role) {
        userManagementService.changeUserRole(userId, role);
        return ResponseEntity.ok().build();
    }
}