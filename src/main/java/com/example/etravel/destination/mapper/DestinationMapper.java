package com.example.etravel.destination.mapper;


import com.example.etravel.destination.domain.City;
import com.example.etravel.destination.domain.Country;
import com.example.etravel.destination.domain.Monument;
import com.example.etravel.destination.dto.CityRequestDto;
import com.example.etravel.destination.dto.CityResponseDto;
import com.example.etravel.destination.dto.CountryDto;
import com.example.etravel.destination.dto.MonumentDto;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface DestinationMapper {

    @Mapping(source = "isoCode", target = "isoCode")
    @Mapping(source = "currencyCode", target = "currencyCode")
    @Mapping(source = "dominantLanguages", target = "dominantLanguages")
    CountryDto toCountryDto(Country country);

    Country toCountryEntity(CountryDto countryDto);

    @Mapping(source = "country.name", target = "countryName")
    @Mapping(source = "dominantLanguage", target = "dominantLanguage")
    CityResponseDto toCityDto(City city);

    City toCityEntity(CityRequestDto dto);

    @Mapping(source = "city.name", target = "cityName")
    MonumentDto toMonumentDto(Monument monument);


    Monument toMonumentEntity(MonumentDto monumentDto);
}
