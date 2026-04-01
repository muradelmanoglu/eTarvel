package com.example.etravel.admin.dto;

public record RevenueReportDTO(
        long totalBookings,
        double totalRevenue,
        double platformRevenue,
        long totalUsers,
        long totalEstablishments
) {}