package com.example.etravel.booking.dto;

import lombok.Data;
import java.util.List;

@Data
public class TourBookingRequestDto {
    private Long tourId;
    private Integer guestCount;
    private List<String> additionalGuests;
}