package com.example.etravel.business.dto;

import jakarta.validation.constraints.NotBlank;

public record BusinessOwnerDto(
        Long id,

        @NotBlank(message = "Şirkət adı boş ola bilməz")
        String companyName,

        @NotBlank(message = "VÖEN (Tax Number) boş ola bilməz")
        String taxNumber,

        @NotBlank(message = "Əlaqə nömrəsi boş ola bilməz")
        String contactPhone
) {}