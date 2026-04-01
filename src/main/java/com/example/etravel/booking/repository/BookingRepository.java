package com.example.etravel.booking.repository;

import com.example.etravel.booking.domain.Booking;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookingRepository extends JpaRepository<Booking, Long> {
    List<Booking> findByUserId(Long userId);
    List<Booking> findByEstablishmentId(Long establishmentId);
    @Query("SELECT b FROM Booking b WHERE b.establishment.owner.user.email = :ownerEmail")
    List<Booking> findBookingsByBusinessOwnerEmail(@Param("ownerEmail") String ownerEmail);

    @Query("SELECT b FROM Booking b WHERE b.tour.manager.email = :email")
    List<Booking> findBookingsByTourManagerEmail(@Param("email") String email);
}