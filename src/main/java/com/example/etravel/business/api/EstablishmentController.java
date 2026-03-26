package com.example.etravel.business.api;

import com.example.etravel.business.domain.EstablishmentType;
import com.example.etravel.business.dto.EstablishmentRequestDto;
import com.example.etravel.business.dto.EstablishmentResponseDto;
import com.example.etravel.business.service.EstablishmentService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/business")
@RequiredArgsConstructor
public class EstablishmentController {

    private final EstablishmentService establishmentService;

    @PostMapping("/establishments")
    public ResponseEntity<EstablishmentResponseDto> createEstablishment(@RequestBody EstablishmentRequestDto dto) {
        return new ResponseEntity<>(establishmentService.createEstablishment(dto), HttpStatus.CREATED);
    }

    @GetMapping("/cities/{cityId}/establishments")
    public ResponseEntity<List<EstablishmentResponseDto>> getAllEstablishmentsByCity(@PathVariable Long cityId) {
        return ResponseEntity.ok(establishmentService.getEstablishmentsByCity(cityId));
    }

    @GetMapping("/cities/{cityId}/establishments/filter")
    public ResponseEntity<List<EstablishmentResponseDto>> getEstablishmentsByCategory(
            @PathVariable Long cityId,
            @RequestParam EstablishmentType category) { // "type" → "category" dəyişdirildi
        return ResponseEntity.ok(establishmentService.getEstablishmentsByCityAndCategory(cityId, category));
    }
}