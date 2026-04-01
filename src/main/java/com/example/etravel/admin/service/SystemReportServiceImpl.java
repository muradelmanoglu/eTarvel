package com.example.etravel.admin.service;

import com.example.etravel.admin.dto.RevenueReportDTO;
import com.example.etravel.auth.repository.UserRepository;
import com.example.etravel.booking.domain.ReservationStatus;
import com.example.etravel.booking.repository.BookingRepository;
import com.example.etravel.business.repository.EstablishmentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class SystemReportServiceImpl implements SystemReportService {

    private final BookingRepository bookingRepository;
    private final UserRepository userRepository;
    private final EstablishmentRepository establishmentRepository;

    @Override
    public RevenueReportDTO getGeneralReport() {
        long totalUsers = userRepository.count();
        long totalEstablishments = establishmentRepository.count();
        long totalBookings = bookingRepository.count();

        double totalRevenue = bookingRepository.findAll().stream()
                .filter(b -> b.getTotalPrice() != null)
                .mapToDouble(b -> b.getTotalPrice())
                .sum();

        // Yalnız TƏSDİQLƏNMİŞ rezervasiyaların 10%-i platformanın gəliridir
        double confirmedRevenue = bookingRepository.findAll().stream()
                .filter(b -> b.getStatus() == ReservationStatus.CONFIRMED && b.getTotalPrice() != null)
                .mapToDouble(b -> b.getTotalPrice())
                .sum();
        double platformRevenue = confirmedRevenue * 0.10;

        return new RevenueReportDTO(totalBookings, totalRevenue, platformRevenue, totalUsers, totalEstablishments);
    }
}