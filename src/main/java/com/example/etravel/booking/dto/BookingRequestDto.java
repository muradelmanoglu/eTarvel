package com.example.etravel.booking.dto;

import jakarta.validation.constraints.Future;
import jakarta.validation.constraints.FutureOrPresent;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDate;

public record BookingRequestDto(
        @NotNull(message = "Məkan ID-si mütləqdir")
        Long establishmentId,

        @NotNull(message = "Giriş tarixi mütləqdir")
        @FutureOrPresent(message = "Giriş tarixi keçmişdə ola bilməz")
        LocalDate checkInDate,

        @NotNull(message = "Çıxış tarixi mütləqdir")
        @Future(message = "Çıxış tarixi giriş tarixindən sonra olmalıdır")
        LocalDate checkOutDate,

        @NotNull(message = "Qonaq sayı mütləqdir")
        @Min(value = 1, message = "Ən azı 1 qonaq olmalıdır")
        Integer guestCount
) {}