package com.example.etravel.booking.service;

import com.example.etravel.booking.dto.BookingRequestDto;
import com.example.etravel.booking.dto.BookingResponseDto;
import com.example.etravel.booking.dto.PaymentRequestDto;

import java.util.List;

public interface BookingService {
    BookingResponseDto createBooking(String userEmail, BookingRequestDto dto);
    List<BookingResponseDto> getUserBookings(String userEmail);
    BookingResponseDto payForBooking(Long bookingId, String userEmail, PaymentRequestDto paymentRequest);
}