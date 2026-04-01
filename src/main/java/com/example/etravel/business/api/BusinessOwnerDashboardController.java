package com.example.etravel.business.api;

import com.example.etravel.booking.domain.Booking;
import com.example.etravel.booking.domain.ReservationStatus;
import com.example.etravel.booking.dto.BookingResponseDto;
import com.example.etravel.booking.mapper.BookingMapper;
import com.example.etravel.booking.repository.BookingRepository;
import com.example.etravel.business.dto.EstablishmentResponseDto;
import com.example.etravel.business.mapper.BusinessMapper;
import com.example.etravel.business.repository.EstablishmentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/business-owner/dashboard")
@RequiredArgsConstructor
public class BusinessOwnerDashboardController {

    private final EstablishmentRepository establishmentRepository;
    private final BookingRepository bookingRepository;
    private final BusinessMapper businessMapper;
    private final BookingMapper bookingMapper;

    @GetMapping("/my-establishments")
    public ResponseEntity<List<EstablishmentResponseDto>> getMyEstablishments(Authentication auth) {
        String email = auth.getName();
        List<EstablishmentResponseDto> establishments = establishmentRepository.findEstablishmentsByOwnerEmail(email)
                .stream().map(businessMapper::toEstablishmentDto).collect(Collectors.toList());
        return ResponseEntity.ok(establishments);
    }

    @GetMapping("/my-bookings")
    public ResponseEntity<List<BookingResponseDto>> getMyBookings(Authentication auth) {
        String email = auth.getName();
        List<BookingResponseDto> bookings = bookingRepository.findBookingsByBusinessOwnerEmail(email)
                .stream().map(bookingMapper::toDto).collect(Collectors.toList());
        return ResponseEntity.ok(bookings);
    }

    @PatchMapping("/bookings/{id}/confirm")
    public ResponseEntity<Void> confirmBooking(@PathVariable Long id, Authentication auth) {
        Booking booking = bookingRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Rezervasiya tapılmadı"));
        booking.setStatus(ReservationStatus.PARTIALLY_PAID);
        bookingRepository.save(booking);
        return ResponseEntity.ok().build();
    }

    @PatchMapping("/bookings/{id}/cancel")
    public ResponseEntity<Void> cancelBooking(@PathVariable Long id, Authentication auth) {
        Booking booking = bookingRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Rezervasiya tapılmadı"));
        booking.setStatus(ReservationStatus.CANCELLED);
        bookingRepository.save(booking);
        return ResponseEntity.ok().build();
    }

}