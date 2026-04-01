package com.example.etravel.booking.dto;

public record PaymentRequestDto(
        String cardNumber,
        String expiryDate,
        String cvv,
        Double paymentPercentage
) {}