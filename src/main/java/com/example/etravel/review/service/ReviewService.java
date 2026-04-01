package com.example.etravel.review.service;

import com.example.etravel.review.dto.ReviewRequestDto;
import com.example.etravel.review.dto.ReviewResponseDto;

import java.util.List;

public interface ReviewService {
    ReviewResponseDto createReview(String userEmail, ReviewRequestDto requestDto);
    List<ReviewResponseDto> getReviewsForEstablishment(Long establishmentId);
    Double getAverageRatingForEstablishment(Long establishmentId);
}