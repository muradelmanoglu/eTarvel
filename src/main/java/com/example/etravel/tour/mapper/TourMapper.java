package com.example.etravel.tour.mapper;

import com.example.etravel.tour.domain.TourPackage;
import com.example.etravel.tour.dto.TourRequestDto;
import com.example.etravel.tour.dto.TourResponseDto;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface TourMapper {

    @Mapping(source = "city.name", target = "cityName")
    TourResponseDto toDto(TourPackage tourPackage);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "city", ignore = true)
    TourPackage toEntity(TourRequestDto requestDto);
}