package com.example.etravel.booking.domain;

import com.example.etravel.auth.domain.User;
import com.example.etravel.business.domain.Establishment;
import com.example.etravel.tour.domain.TourPackage;
import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.time.LocalDate;

@Entity
@Table(name = "bookings")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class Booking {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "establishment_id", nullable = true)
    Establishment establishment;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    ReservationStatus status = ReservationStatus.PENDING;

    @Column(nullable = false)
    LocalDate checkInDate;

    @Column(nullable = false)
    LocalDate checkOutDate;

    @Column(nullable = false)
    Integer guestCount;

    Double totalPrice;

    @Builder.Default
    Double paidAmount = 0.0;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "tour_package_id")
    TourPackage tour;

    @Column(columnDefinition = "TEXT")
    String notes;
}