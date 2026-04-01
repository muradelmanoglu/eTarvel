package com.example.etravel.destination.service;

import com.example.etravel.destination.domain.City;
import com.example.etravel.destination.domain.Country;
import com.example.etravel.destination.domain.Monument;
import com.example.etravel.destination.dto.*;
import com.example.etravel.destination.mapper.DestinationMapper;
import com.example.etravel.destination.repository.CityRepository;
import com.example.etravel.destination.repository.CountryRepository;
import com.example.etravel.destination.repository.MonumentRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class DestinationServiceImpl implements DestinationService {

    private final CountryRepository countryRepository;
    private final CityRepository cityRepository;
    private final MonumentRepository monumentRepository;
    private final DestinationMapper destinationMapper;

    @Override
    @Transactional
    public CountryDto createCountry(CountryDto countryDto) {
        Country country = destinationMapper.toCountryEntity(countryDto);
        return destinationMapper.toCountryDto(countryRepository.save(country));
    }

    @Override
    @Transactional
    public CityResponseDto createCity(Long countryId, CityRequestDto cityDto) {
        Country country = countryRepository.findById(countryId)
                .orElseThrow(() -> new RuntimeException("Ölkə tapılmadı!"));

        City city = destinationMapper.toCityEntity(cityDto);
        city.setCountry(country);

        return destinationMapper.toCityDto(cityRepository.save(city));
    }

    @Override
    @Transactional
    public MonumentDto createMonument(Long cityId, MonumentDto monumentDto) {
        City city = cityRepository.findById(cityId)
                .orElseThrow(() -> new RuntimeException("Şəhər tapılmadı!"));

        Monument monument = destinationMapper.toMonumentEntity(monumentDto);
        monument.setCity(city);

        return destinationMapper.toMonumentDto(monumentRepository.save(monument));
    }

    @Override
    public List<CityResponseDto> getCitiesByCountry(Long countryId) {
        return cityRepository.findByCountryId(countryId).stream()
                .map(destinationMapper::toCityDto)
                .collect(Collectors.toList());
    }

    @Override
    public List<MonumentDto> getMonumentsByCity(Long cityId) {
        return monumentRepository.findByCityId(cityId).stream()
                .map(destinationMapper::toMonumentDto)
                .collect(Collectors.toList());
    }

    @Override
    public List<CountryDto> getAllCountries() {
        return countryRepository.findAll()
                .stream()
                .map(destinationMapper::toCountryDto)
                .toList();
    }

    @Override
    public MonumentDto getMonumentById(Long id) {
        Monument monument = monumentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Abidə tapılmadı!"));
        return destinationMapper.toMonumentDto(monument);
    }

}