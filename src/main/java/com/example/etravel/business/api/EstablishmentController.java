package com.example.etravel.business.api;

import com.example.etravel.business.domain.EstablishmentType;
import com.example.etravel.business.dto.EstablishmentRequestDto;
import com.example.etravel.business.dto.EstablishmentResponseDto;
import com.example.etravel.business.service.EstablishmentService;
import lombok.RequiredArgsConstructor;
import org.apache.tomcat.util.net.openssl.ciphers.Authentication;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.security.Principal;
import java.util.List;

@RestController
@RequestMapping("/api/v1/business")
@RequiredArgsConstructor
public class EstablishmentController {

    private final EstablishmentService establishmentService;

    @GetMapping("/cities/{cityId}/establishments")
    public ResponseEntity<List<EstablishmentResponseDto>> getEstablishmentsByCity(@PathVariable Long cityId) {
        return ResponseEntity.ok(establishmentService.getEstablishmentsByCity(cityId));
    }

    @GetMapping("/establishments/{id}")
    public ResponseEntity<EstablishmentResponseDto> getEstablishmentById(@PathVariable Long id) {
        return ResponseEntity.ok(establishmentService.getEstablishmentById(id));
    }

    @GetMapping("/cities/{cityId}/establishments/filter")
    public ResponseEntity<List<EstablishmentResponseDto>> getEstablishmentsByCategory(
            @PathVariable Long cityId,
            @RequestParam EstablishmentType category) {
        return ResponseEntity.ok(establishmentService.getEstablishmentsByCityAndCategory(cityId, category));
    }

    @PostMapping("/establishments")
    public ResponseEntity<EstablishmentResponseDto> createEstablishment(
            @RequestBody EstablishmentRequestDto dto,
            Authentication authentication) {

        // Əgər authentication null-dursa (istifadəçi daxil olmayıbsa)
        if (authentication == null || authentication.name() == null) {
            return new ResponseEntity<>(HttpStatus.UNAUTHORIZED);
        }

        String userEmail = authentication.name();
        return new ResponseEntity<>(establishmentService.createEstablishment(dto, userEmail), HttpStatus.CREATED);
    }
}