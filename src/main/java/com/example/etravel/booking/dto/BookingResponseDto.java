package com.example.etravel.booking.dto;

import java.time.LocalDate;

public record BookingResponseDto(
        Long id,
        String establishmentName,
        String tourTitle,
        Long tourId,
        LocalDate checkInDate,
        LocalDate checkOutDate,
        Integer guestCount,
        Double totalPrice,
        Double paidAmount,
        Double remainingAmount,
        String status
) {}