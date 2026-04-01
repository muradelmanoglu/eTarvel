package com.example.etravel.tour.service;

import com.example.etravel.auth.domain.User;
import com.example.etravel.auth.repository.UserRepository;
import com.example.etravel.destination.domain.City;
import com.example.etravel.destination.repository.CityRepository;
import com.example.etravel.tour.domain.TourPackage;
import com.example.etravel.tour.dto.TourRequestDto;
import com.example.etravel.tour.dto.TourResponseDto;
import com.example.etravel.tour.mapper.TourMapper;
import com.example.etravel.tour.repository.TourRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class TourServiceImpl implements TourService {

    private final TourRepository tourRepository;
    private final CityRepository cityRepository;
    private final UserRepository userRepository;
    private final TourMapper tourMapper;

    @Override
    @Transactional
    public TourResponseDto createTour(TourRequestDto requestDto, String managerEmail) {
        City city = cityRepository.findById(requestDto.cityId())
                .orElseThrow(() -> new RuntimeException("Şəhər tapılmadı"));

        User manager = userRepository.findByEmail(managerEmail)
                .orElseThrow(() -> new RuntimeException("Manager tapılmadı: " + managerEmail));

        TourPackage tourPackage = tourMapper.toEntity(requestDto);
        tourPackage.setCity(city);
        tourPackage.setManager(manager);

        return tourMapper.toDto(tourRepository.save(tourPackage));
    }

    @Override
    public List<TourResponseDto> getAllTours() {
        return tourRepository.findAll().stream()
                .map(tourMapper::toDto)
                .collect(Collectors.toList());
    }

    @Override
    public List<TourResponseDto> getToursByCity(Long cityId) {
        return tourRepository.findByCityId(cityId).stream()
                .map(tourMapper::toDto)
                .collect(Collectors.toList());
    }

    @Override
    public TourResponseDto getTourById(Long id) {
        return tourRepository.findById(id)
                .map(tourMapper::toDto)
                .orElseThrow(() -> new RuntimeException("Tur tapılmadı: " + id));
    }
}