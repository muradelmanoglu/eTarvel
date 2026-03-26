package com.example.etravel.business.service;

import com.example.etravel.business.domain.BusinessOwner;
import com.example.etravel.business.domain.Contract;
import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.domain.EstablishmentType;
import com.example.etravel.business.dto.EstablishmentRequestDto;
import com.example.etravel.business.dto.EstablishmentResponseDto;
import com.example.etravel.business.mapper.BusinessMapper;
import com.example.etravel.business.repository.BusinessOwnerRepository;
import com.example.etravel.business.repository.ContractRepository;
import com.example.etravel.business.repository.EstablishmentRepository;
import com.example.etravel.destination.domain.City;
import com.example.etravel.destination.repository.CityRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class EstablishmentServiceImpl implements EstablishmentService {

    private final EstablishmentRepository establishmentRepository;
    private final CityRepository cityRepository;
    private final BusinessMapper businessMapper;

    @Override
    @Transactional
    public EstablishmentResponseDto createEstablishment(EstablishmentRequestDto dto) {
        City city = cityRepository.findById(dto.cityId())
                .orElseThrow(() -> new RuntimeException("Şəhər tapılmadı!"));

        Establishment establishment = businessMapper.toEstablishmentEntity(dto);
        establishment.setCity(city);

        return businessMapper.toEstablishmentDto(establishmentRepository.save(establishment));
    }

    @Override
    public List<EstablishmentResponseDto> getEstablishmentsByCity(Long cityId) {
        return establishmentRepository.findByCityId(cityId).stream()
                .map(businessMapper::toEstablishmentDto)
                .collect(Collectors.toList());
    }

    @Override
    public List<EstablishmentResponseDto> getEstablishmentsByCityAndCategory(Long cityId, EstablishmentType category) {
        return establishmentRepository.findByCityIdAndCategory(cityId, category).stream()
                .map(businessMapper::toEstablishmentDto)
                .collect(Collectors.toList());
    }
}
