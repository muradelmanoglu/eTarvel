package com.example.etravel.destination.api;

import com.example.etravel.destination.dto.*;
import com.example.etravel.destination.service.DestinationService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/destinations")
@RequiredArgsConstructor
public class DestinationController {

    private final DestinationService destinationService;

    @PostMapping("/countries")
    public ResponseEntity<CountryDto> createCountry(@RequestBody CountryDto countryDto) {
        return new ResponseEntity<>(destinationService.createCountry(countryDto), HttpStatus.CREATED);
    }

    @GetMapping("/countries")
    public ResponseEntity<List<CountryDto>> getAllCountries() {
        return ResponseEntity.ok(destinationService.getAllCountries());
    }

    @PostMapping("/countries/{countryId}/cities")
    public ResponseEntity<CityResponseDto> createCity(@PathVariable Long countryId, @RequestBody CityRequestDto cityDto) {
        return new ResponseEntity<>(destinationService.createCity(countryId, cityDto), HttpStatus.CREATED);
    }

    @PostMapping("/cities/{cityId}/monuments")
    public ResponseEntity<MonumentDto> createMonument(@PathVariable Long cityId, @RequestBody MonumentDto monumentDto) {
        return new ResponseEntity<>(destinationService.createMonument(cityId, monumentDto), HttpStatus.CREATED);
    }

    @GetMapping("/countries/{countryId}/cities")
    public ResponseEntity<List<CityResponseDto>> getCitiesByCountry(@PathVariable Long countryId) {
        return ResponseEntity.ok(destinationService.getCitiesByCountry(countryId));
    }

    @GetMapping("/cities/{cityId}/monuments")
    public ResponseEntity<List<MonumentDto>> getMonumentsByCity(@PathVariable Long cityId) {
        return ResponseEntity.ok(destinationService.getMonumentsByCity(cityId));
    }

    @GetMapping("/monuments/{id}")
    public ResponseEntity<MonumentDto> getMonumentById(@PathVariable Long id) {
        return ResponseEntity.ok(destinationService.getMonumentById(id));
    }
}