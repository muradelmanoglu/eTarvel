package com.example.etravel.tour.api;

import com.example.etravel.booking.domain.Booking;
import com.example.etravel.booking.domain.ReservationStatus;
import com.example.etravel.booking.repository.BookingRepository;
import com.example.etravel.tour.dto.TourResponseDto;
import com.example.etravel.tour.mapper.TourMapper;
import com.example.etravel.tour.repository.TourRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/tour-manager/dashboard")
@RequiredArgsConstructor
public class TourManagerDashboardController {

    private final TourRepository tourRepository;
    private final TourMapper tourMapper;
    private final BookingRepository bookingRepository;

    @GetMapping("/my-tours")
    public ResponseEntity<List<TourResponseDto>> getMyTours(Authentication auth) {
        return ResponseEntity.ok(
                tourRepository.findToursByManagerEmail(auth.getName())
                        .stream().map(tourMapper::toDto).collect(Collectors.toList())
        );
    }

    @GetMapping("/bookings")
    public ResponseEntity<List<Map<String, Object>>> getMyTourBookings(Authentication auth) {
        List<Booking> bookings = bookingRepository.findBookingsByTourManagerEmail(auth.getName());
        List<Map<String, Object>> result = bookings.stream().map(b -> Map.<String, Object>of(
                "id",            b.getId(),
                "tourId",        b.getTour() != null ? b.getTour().getId() : "",
                "tourTitle",     b.getTour() != null ? b.getTour().getTitle() : "",
                "userFirstName", b.getUser().getFirstName(),
                "userLastName",  b.getUser().getLastName(),
                "userEmail",     b.getUser().getEmail(),
                "guestCount",    b.getGuestCount(),
                "totalPrice",    b.getTotalPrice() != null ? b.getTotalPrice() : 0.0,
                "paidAmount",    b.getPaidAmount() != null ? b.getPaidAmount() : 0.0,
                "status",        b.getStatus().name()
        )).collect(Collectors.toList());
        return ResponseEntity.ok(result);
    }

    @PatchMapping("/bookings/{id}/confirm")
    public ResponseEntity<Void> confirmBooking(@PathVariable Long id, Authentication auth) {
        Booking booking = bookingRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Rezervasiya tapılmadı"));

        if (booking.getTour() == null || !booking.getTour().getManager().getEmail().equals(auth.getName())) {
            return ResponseEntity.status(403).build();
        }

        if (booking.getStatus() != ReservationStatus.PARTIALLY_PAID &&
                booking.getStatus() != ReservationStatus.AWAITING_CONFIRMATION) {
            throw new RuntimeException("Bu rezervasiya hələ ödəniş edilməyib, təsdiqləmək olmaz.");
        }

        booking.setStatus(ReservationStatus.CONFIRMED);
        bookingRepository.save(booking);
        return ResponseEntity.ok().build();
    }

    @PatchMapping("/bookings/{id}/cancel")
    public ResponseEntity<Void> cancelBooking(@PathVariable Long id, Authentication auth) {
        Booking booking = bookingRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Rezervasiya tapılmadı"));

        if (booking.getTour() == null || !booking.getTour().getManager().getEmail().equals(auth.getName())) {
            return ResponseEntity.status(403).build();
        }

        booking.setStatus(ReservationStatus.CANCELLED);
        bookingRepository.save(booking);
        return ResponseEntity.ok().build();
    }
}