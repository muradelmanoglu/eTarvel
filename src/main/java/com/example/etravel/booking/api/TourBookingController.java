package com.example.etravel.booking.api;

import com.example.etravel.booking.dto.BookingResponseDto;
import com.example.etravel.booking.dto.PaymentRequestDto;
import com.example.etravel.booking.dto.TourBookingRequestDto;
import com.example.etravel.booking.service.TourBookingService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/tour-bookings")
@RequiredArgsConstructor
@CrossOrigin(origins = {"http://localhost:5173", "http://localhost:5174"})
public class TourBookingController {

    private final TourBookingService tourBookingService;

    @PostMapping
    public ResponseEntity<?> createTourBooking(
            @RequestBody TourBookingRequestDto dto,
            Authentication authentication) {
        if (authentication == null) {
            return ResponseEntity.status(401).body("Xəta: Token oxuna bilmədi!");
        }
        return ResponseEntity.ok(tourBookingService.bookTour(dto, authentication.getName()));
    }

    @PostMapping("/{id}/pay")
    public ResponseEntity<BookingResponseDto> payForTour(
            @PathVariable Long id,
            @RequestBody PaymentRequestDto paymentRequest,
            Authentication authentication) {
        return ResponseEntity.ok(tourBookingService.payForTour(id, authentication.getName(), paymentRequest));
    }
}