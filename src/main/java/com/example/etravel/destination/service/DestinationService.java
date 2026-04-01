package com.example.etravel.destination.service;

import com.example.etravel.destination.domain.City;
import com.example.etravel.destination.domain.Country;
import com.example.etravel.destination.domain.Monument;
import com.example.etravel.destination.dto.CityRequestDto;
import com.example.etravel.destination.dto.CityResponseDto;
import com.example.etravel.destination.dto.CountryDto;
import com.example.etravel.destination.dto.MonumentDto;

import java.util.List;

public interface DestinationService {

    CountryDto createCountry(CountryDto countryDto);
    CityResponseDto createCity(Long countryId, CityRequestDto cityDto);
    MonumentDto createMonument(Long cityId, MonumentDto monumentDto);

    List<CityResponseDto> getCitiesByCountry(Long countryId);
    List<MonumentDto> getMonumentsByCity(Long cityId);

    List<CountryDto> getAllCountries();

    MonumentDto getMonumentById(Long id);
}
