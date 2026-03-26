package com.example.etravel.common.security; // Öz paketinə uyğun dəyiş

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
                .csrf(csrf -> csrf.disable()) // Postman və Swagger-dən gələn POST sorğularını bloklamaması üçün
                .authorizeHttpRequests(auth -> auth
                        // Swagger-in linklərinə sərbəst giriş veririk
                        .requestMatchers(
                                "/v3/api-docs/**",
                                "/swagger-ui/**",
                                "/swagger-ui.html"
                        ).permitAll()
                        // Hələlik digər yazdığımız API-lara da sərbəst giriş veririk ki, test edə bilək
                        .anyRequest().permitAll()
                );

        return http.build();
    }
}