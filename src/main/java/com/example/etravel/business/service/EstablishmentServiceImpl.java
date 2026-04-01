package com.example.etravel.business.service;

import com.example.etravel.auth.domain.User;
import com.example.etravel.auth.repository.UserRepository;
import com.example.etravel.business.domain.BusinessOwner;
import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.domain.EstablishmentType;
import com.example.etravel.business.dto.EstablishmentRequestDto;
import com.example.etravel.business.dto.EstablishmentResponseDto;
import com.example.etravel.business.repository.BusinessOwnerRepository;
import com.example.etravel.business.repository.EstablishmentRepository;
import com.example.etravel.destination.domain.City;
import com.example.etravel.destination.repository.CityRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class EstablishmentServiceImpl implements EstablishmentService {

    private final EstablishmentRepository establishmentRepository;
    private final CityRepository cityRepository;
    private final UserRepository userRepository;
    private final BusinessOwnerRepository businessOwnerRepository;

    @Override
    public List<EstablishmentResponseDto> getEstablishmentsByCity(Long cityId) {
        return establishmentRepository.findByCityId(cityId).stream()
                .map(this::toDto).collect(Collectors.toList());
    }

    @Override
    public EstablishmentResponseDto getEstablishmentById(Long id) {
        Establishment e = establishmentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Məkan tapılmadı: " + id));
        return toDto(e);
    }

    @Override
    public List<EstablishmentResponseDto> getEstablishmentsByCityAndCategory(Long cityId, EstablishmentType category) {
        return establishmentRepository.findByCity_IdAndType(cityId, category).stream()
                .map(this::toDto).collect(Collectors.toList());
    }

    @Override
    @Transactional
    public EstablishmentResponseDto createEstablishment(EstablishmentRequestDto dto, String email) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("İstifadəçi tapılmadı: " + email));
        BusinessOwner owner = businessOwnerRepository.findByUser(user)
                .orElseThrow(() -> new RuntimeException("Siz biznes sahibi deyilsiniz!"));
        City city = cityRepository.findByName(dto.cityName())
                .orElseThrow(() -> new RuntimeException("Şəhər tapılmadı: " + dto.cityName()));

        Establishment e = new Establishment();
        e.setName(dto.name());
        e.setDescription(dto.description());
        e.setType(dto.type());
        e.setImageUrl(dto.imageUrl());
        e.setLatitude(dto.latitude());
        e.setLongitude(dto.longitude());
        e.setPricePerDay(dto.pricePerDay());
        e.setCity(city);
        e.setOwner(owner);

        return toDto(establishmentRepository.save(e));
    }

    private EstablishmentResponseDto toDto(Establishment e) {
        return new EstablishmentResponseDto(
                e.getId(), e.getName(), e.getDescription(), e.getType(),
                e.getCity() != null ? e.getCity().getName() : null,
                e.getImageUrl(), e.getLatitude(), e.getLongitude()
        );
    }
}