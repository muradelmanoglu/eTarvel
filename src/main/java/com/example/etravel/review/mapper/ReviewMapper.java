package com.example.etravel.review.mapper;

import com.example.etravel.review.domain.Review;
import com.example.etravel.review.dto.ReviewResponseDto;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface ReviewMapper {

    @Mapping(target = "userFullName", expression = "java(review.getUser().getFirstName() + ' ' + review.getUser().getLastName())")
    @Mapping(source = "establishment.name", target = "establishmentName")
    ReviewResponseDto toDto(Review review);
}