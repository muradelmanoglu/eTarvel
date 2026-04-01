package com.example.etravel.booking.service;

import com.example.etravel.auth.domain.User;
import com.example.etravel.auth.repository.UserRepository;
import com.example.etravel.booking.domain.Booking;
import com.example.etravel.booking.domain.ReservationStatus;
import com.example.etravel.booking.dto.BookingRequestDto;
import com.example.etravel.booking.dto.BookingResponseDto;
import com.example.etravel.booking.dto.PaymentRequestDto;
import com.example.etravel.booking.mapper.BookingMapper;
import com.example.etravel.booking.repository.BookingRepository;
import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.repository.EstablishmentRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class BookingServiceImpl implements BookingService {

    private final BookingRepository bookingRepository;
    private final UserRepository userRepository;
    private final EstablishmentRepository establishmentRepository;
    private final BookingMapper bookingMapper;

    @Override
    @Transactional
    public BookingResponseDto createBooking(String userEmail, BookingRequestDto dto) {
        User user = userRepository.findByEmail(userEmail)
                .orElseThrow(() -> new RuntimeException("İstifadəçi tapılmadı: " + userEmail));

        Establishment establishment = establishmentRepository.findById(dto.establishmentId())
                .orElseThrow(() -> new RuntimeException("Məkan tapılmadı: " + dto.establishmentId()));

        if (dto.checkInDate().isAfter(dto.checkOutDate())) {
            throw new RuntimeException("Giriş tarixi çıxış tarixindən sonra ola bilməz.");
        }

        long days = ChronoUnit.DAYS.between(dto.checkInDate(), dto.checkOutDate());
        if (days <= 0) days = 1;

        double pricePerDay = (establishment.getPricePerDay() != null && establishment.getPricePerDay() > 0)
                ? establishment.getPricePerDay() : 50.0;
        double totalPrice = days * pricePerDay;

        Booking booking = Booking.builder()
                .user(user)
                .establishment(establishment)
                .checkInDate(dto.checkInDate())
                .checkOutDate(dto.checkOutDate())
                .guestCount(dto.guestCount())
                .status(ReservationStatus.PENDING)
                .totalPrice(totalPrice)
                .paidAmount(0.0)
                .build();

        return bookingMapper.toDto(bookingRepository.save(booking));
    }

    @Override
    public List<BookingResponseDto> getUserBookings(String userEmail) {
        User user = userRepository.findByEmail(userEmail)
                .orElseThrow(() -> new RuntimeException("İstifadəçi tapılmadı"));
        return bookingRepository.findByUserId(user.getId()).stream()
                .map(bookingMapper::toDto)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public BookingResponseDto payForBooking(Long bookingId, String userEmail, PaymentRequestDto paymentRequest) {
        Booking booking = bookingRepository.findById(bookingId)
                .orElseThrow(() -> new RuntimeException("Rezervasiya tapılmadı"));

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

        if (newPaid >= total - 0.01) {
            booking.setStatus(ReservationStatus.AWAITING_CONFIRMATION);
        } else {
            booking.setStatus(ReservationStatus.PARTIALLY_PAID);
        }

        bookingRepository.save(booking);
        return bookingMapper.toDto(booking);
    }
}