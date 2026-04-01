package com.example.etravel.tour.service;

import com.example.etravel.tour.dto.TourRequestDto;
import com.example.etravel.tour.dto.TourResponseDto;

import java.util.List;

public interface TourService {
    TourResponseDto createTour(TourRequestDto requestDto, String managerEmail);
    List<TourResponseDto> getAllTours();
    List<TourResponseDto> getToursByCity(Long cityId);
    TourResponseDto getTourById(Long id);
}