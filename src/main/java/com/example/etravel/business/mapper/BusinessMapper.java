package com.example.etravel.business.mapper;

import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.dto.EstablishmentRequestDto;
import com.example.etravel.business.dto.EstablishmentResponseDto;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface BusinessMapper {

    @Mapping(source = "city.name", target = "cityName")
    EstablishmentResponseDto toEstablishmentDto(Establishment establishment);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "city", ignore = true)
    @Mapping(target = "owner", ignore = true)
    Establishment toEstablishmentEntity(EstablishmentRequestDto dto);
}