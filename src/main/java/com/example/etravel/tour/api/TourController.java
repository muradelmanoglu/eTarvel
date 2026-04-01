package com.example.etravel.tour.api;

import com.example.etravel.tour.dto.TourRequestDto;
import com.example.etravel.tour.dto.TourResponseDto;
import com.example.etravel.tour.service.TourService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/tours")
@RequiredArgsConstructor
public class TourController {

    private final TourService tourService;

    @PostMapping
    public ResponseEntity<TourResponseDto> createTour(
            @Valid @RequestBody TourRequestDto requestDto,
            Authentication authentication) {
        String managerEmail = authentication.getName();
        return new ResponseEntity<>(tourService.createTour(requestDto, managerEmail), HttpStatus.CREATED);
    }

    @GetMapping
    public ResponseEntity<List<TourResponseDto>> getAllTours() {
        return ResponseEntity.ok(tourService.getAllTours());
    }

    @GetMapping("/city/{cityId}")
    public ResponseEntity<List<TourResponseDto>> getToursByCity(@PathVariable Long cityId) {
        return ResponseEntity.ok(tourService.getToursByCity(cityId));
    }

    @GetMapping("/{id}")
    public ResponseEntity<TourResponseDto> getTourById(@PathVariable Long id) {
        return ResponseEntity.ok(tourService.getTourById(id));
    }
}