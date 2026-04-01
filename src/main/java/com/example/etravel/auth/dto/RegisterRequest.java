package com.example.etravel.auth.dto;

import com.example.etravel.auth.domain.Role;
import com.example.etravel.common.validation.ValidPassword;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record RegisterRequest(
        @NotBlank(message = "Ad boş ola bilməz")
        String firstName,

        @NotBlank(message = "Soyad boş ola bilməz")
        String lastName,

        @NotBlank(message = "Email boş ola bilməz")
        @Email(message = "Düzgün email formatı daxil edin (məs: numune@mail.com)")
        String email,

        @NotBlank(message = "Şifrə boş ola bilməz")
        @Size(min = 8, message = "Şifrə ən azı 8 simvol olmalıdır")
        @ValidPassword
        String password,

        String phoneNumber,

        Role role
) {}
