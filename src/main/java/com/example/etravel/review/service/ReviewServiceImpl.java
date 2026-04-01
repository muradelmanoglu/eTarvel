package com.example.etravel.review.service;

import com.example.etravel.auth.domain.User;
import com.example.etravel.auth.repository.UserRepository;
import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.repository.EstablishmentRepository;
import com.example.etravel.review.domain.Review;
import com.example.etravel.review.dto.ReviewRequestDto;
import com.example.etravel.review.dto.ReviewResponseDto;
import com.example.etravel.review.mapper.ReviewMapper;
import com.example.etravel.review.repository.ReviewRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ReviewServiceImpl implements ReviewService {

    private final ReviewRepository reviewRepository;
    private final UserRepository userRepository;
    private final EstablishmentRepository establishmentRepository;
    private final ReviewMapper reviewMapper;

    @Override
    @Transactional
    public ReviewResponseDto createReview(String userEmail, ReviewRequestDto requestDto) {
        User user = userRepository.findByEmail(userEmail)
                .orElseThrow(() -> new RuntimeException("İstifadəçi tapılmadı"));

        Establishment establishment = establishmentRepository.findById(requestDto.establishmentId())
                .orElseThrow(() -> new RuntimeException("Məkan tapılmadı"));

        Review review = Review.builder()
                .rating(requestDto.rating())
                .comment(requestDto.comment())
                .user(user)
                .establishment(establishment)
                .createdAt(LocalDateTime.now())
                .build();

        return reviewMapper.toDto(reviewRepository.save(review));
    }

    @Override
    public List<ReviewResponseDto> getReviewsForEstablishment(Long establishmentId) {
        return reviewRepository.findByEstablishmentId(establishmentId).stream()
                .map(reviewMapper::toDto)
                .collect(Collectors.toList());
    }

    @Override
    public Double getAverageRatingForEstablishment(Long establishmentId) {
        List<Review> reviews = reviewRepository.findByEstablishmentId(establishmentId);

        if (reviews.isEmpty()) {
            return 0.0;
        }

        double sum = reviews.stream().mapToInt(Review::getRating).sum();
        return Math.round((sum / reviews.size()) * 10.0) / 10.0;
    }
}