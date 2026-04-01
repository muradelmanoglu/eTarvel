package com.example.etravel.auth.service;

import com.example.etravel.auth.domain.Role;
import com.example.etravel.auth.domain.User;
import com.example.etravel.auth.dto.AuthResponse;
import com.example.etravel.auth.dto.LoginRequest;
import com.example.etravel.auth.dto.RegisterRequest;
import com.example.etravel.auth.mapper.AuthMapper;
import com.example.etravel.auth.repository.UserRepository;
import com.example.etravel.common.security.JwtService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final AuthenticationManager authenticationManager;
    private final AuthMapper authMapper;

    @Override
    public AuthResponse register(RegisterRequest request) {
        if (userRepository.existsByEmail(request.email())) {
            throw new RuntimeException("Bu email artıq istifadə olunur!");
        }

        User user = authMapper.toUserEntity(request);
        user.setPassword(passwordEncoder.encode(request.password()));

        if (user.getRole() == null) {
            user.setRole(Role.CUSTOMER);
        }

        userRepository.save(user);
        var jwtToken = jwtService.generateToken(user);

        return new AuthResponse(jwtToken, user.getEmail(), user.getRole().name());
    }

    @Override
    public AuthResponse authenticate(LoginRequest request) {
        authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(request.email(), request.password())
        );

        var user = userRepository.findByEmail(request.email())
                .orElseThrow(() -> new RuntimeException("İstifadəçi tapılmadı"));

        var jwtToken = jwtService.generateToken(user);

        return new AuthResponse(jwtToken, user.getEmail(), user.getRole().name());
    }
}