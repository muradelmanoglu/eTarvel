package com.example.etravel.booking.service;

import com.example.etravel.auth.domain.User;
import com.example.etravel.auth.repository.UserRepository;
import com.example.etravel.booking.domain.Booking;
import com.example.etravel.booking.domain.ReservationStatus;
import com.example.etravel.booking.dto.BookingResponseDto;
import com.example.etravel.booking.dto.PaymentRequestDto;
import com.example.etravel.booking.dto.TourBookingRequestDto;
import com.example.etravel.booking.repository.BookingRepository;
import com.example.etravel.booking.mapper.BookingMapper;
import com.example.etravel.tour.domain.TourPackage;
import com.example.etravel.tour.repository.TourRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class TourBookingServiceImpl implements TourBookingService {

    private final TourRepository tourRepository;
    private final BookingRepository bookingRepository;
    private final UserRepository userRepository;
    private final BookingMapper bookingMapper;

    @Override
    @Transactional
    public BookingResponseDto bookTour(TourBookingRequestDto dto, String email) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("İstifadəçi tapılmadı: " + email));

        TourPackage tour = tourRepository.findById(dto.getTourId())
                .orElseThrow(() -> new RuntimeException("Tur paketi tapılmadı. ID: " + dto.getTourId()));

        Booking booking = new Booking();
        booking.setUser(user);
        booking.setTour(tour);
        booking.setEstablishment(null);
        booking.setCheckInDate(tour.getStartDate());
        booking.setCheckOutDate(tour.getEndDate());
        booking.setGuestCount(dto.getGuestCount());
        booking.setStatus(ReservationStatus.PENDING);
        booking.setPaidAmount(0.0);

        if (dto.getAdditionalGuests() != null && !dto.getAdditionalGuests().isEmpty()) {
            booking.setNotes("Qonaqlar: " + String.join(", ", dto.getAdditionalGuests()));
        }

        booking.setTotalPrice(tour.getPrice() != null ? tour.getPrice() * dto.getGuestCount() : 0.0);
        return bookingMapper.toDto(bookingRepository.save(booking));
    }

    @Override
    @Transactional
    public BookingResponseDto payForTour(Long bookingId, String userEmail, PaymentRequestDto paymentRequest) {
        Booking booking = bookingRepository.findById(bookingId)
                .orElseThrow(() -> new RuntimeException("Tur rezervasiyası tapılmadı"));

        if (!booking.getUser().getEmail().equals(userEmail)) {
            throw new RuntimeException("Bu rezervasiya sizə aid deyil!");
        }

        if (booking.getStatus() == ReservationStatus.CANCELLED) {
            throw new RuntimeException("Bu rezervasiya ləğv edilib.");
        }

        if (booking.getStatus() == ReservationStatus.CONFIRMED) {
            throw new RuntimeException("Bu rezervasiya artıq təsdiqlənib.");
        }

        if (booking.getStatus() == ReservationStatus.AWAITING_CONFIRMATION) {
            throw new RuntimeException("Artıq ödəniş tamamlanıb, menecer təsdiqini gözləyin.");
        }

        double total = booking.getTotalPrice() != null ? booking.getTotalPrice() : 0.0;
        double alreadyPaid = booking.getPaidAmount() != null ? booking.getPaidAmount() : 0.0;
        double remaining = total - alreadyPaid;

        double percentage = (paymentRequest != null && paymentRequest.paymentPercentage() != null)
                ? paymentRequest.paymentPercentage() : 100.0;

        if (percentage < 30.0 || percentage > 100.0) {
            throw new RuntimeException("Ödəniş faizi minimum 30%, maksimum 100% olmalıdır.");
        }

        double payNow = Math.min((total * percentage / 100.0), remaining);
        double newPaid = alreadyPaid + payNow;

        booking.setPaidAmount(newPaid);
        booking.setStatus(newPaid >= total - 0.01
                ? ReservationStatus.AWAITING_CONFIRMATION
                : ReservationStatus.PARTIALLY_PAID);

        bookingRepository.save(booking);
        return bookingMapper.toDto(booking);
    }
}