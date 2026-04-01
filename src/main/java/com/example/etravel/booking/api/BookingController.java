package com.example.etravel.booking.api;

import com.example.etravel.booking.dto.BookingRequestDto;
import com.example.etravel.booking.dto.BookingResponseDto;
import com.example.etravel.booking.dto.PaymentRequestDto;
import com.example.etravel.booking.service.BookingService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/bookings")
@RequiredArgsConstructor
public class BookingController {

    private final BookingService bookingService;

    @PostMapping
    public ResponseEntity<BookingResponseDto> createBooking(
            @Valid @RequestBody BookingRequestDto requestDto,
            Authentication authentication) {
        return new ResponseEntity<>(bookingService.createBooking(authentication.getName(), requestDto), HttpStatus.CREATED);
    }

    @GetMapping("/my-bookings")
    public ResponseEntity<List<BookingResponseDto>> getMyBookings(Authentication authentication) {
        return ResponseEntity.ok(bookingService.getUserBookings(authentication.getName()));
    }

    @PostMapping("/{id}/pay")
    public ResponseEntity<BookingResponseDto> payForBooking(
            @PathVariable Long id,
            @RequestBody PaymentRequestDto paymentRequest,
            Authentication authentication) {
        return ResponseEntity.ok(bookingService.payForBooking(id, authentication.getName(), paymentRequest));
    }
}