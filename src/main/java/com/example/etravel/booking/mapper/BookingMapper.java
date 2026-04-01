package com.example.etravel.booking.mapper;

import com.example.etravel.booking.domain.Booking;
import com.example.etravel.booking.dto.BookingResponseDto;
import org.springframework.stereotype.Component;

@Component
public class BookingMapper {

    public BookingResponseDto toDto(Booking b) {
        double total = b.getTotalPrice() != null ? b.getTotalPrice() : 0.0;
        double paid = b.getPaidAmount() != null ? b.getPaidAmount() : 0.0;
        double remaining = total - paid;

        String estName = (b.getEstablishment() != null) ? b.getEstablishment().getName() : null;
        String tourTitle = (b.getTour() != null) ? b.getTour().getTitle() : null;
        Long tourId = (b.getTour() != null) ? b.getTour().getId() : null;

        return new BookingResponseDto(
                b.getId(),
                estName,
                tourTitle,
                tourId,
                b.getCheckInDate(),
                b.getCheckOutDate(),
                b.getGuestCount(),
                total,
                paid,
                remaining,
                b.getStatus().name()
        );
    }
}