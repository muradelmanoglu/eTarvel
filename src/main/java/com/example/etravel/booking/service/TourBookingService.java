package com.example.etravel.booking.service;

import com.example.etravel.booking.dto.BookingResponseDto;
import com.example.etravel.booking.dto.PaymentRequestDto;
import com.example.etravel.booking.dto.TourBookingRequestDto;

public interface TourBookingService {
    BookingResponseDto bookTour(TourBookingRequestDto dto, String email);
    BookingResponseDto payForTour(Long bookingId, String userEmail, PaymentRequestDto paymentRequest);
}