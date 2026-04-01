package com.example.etravel.review.api;

import com.example.etravel.review.dto.ReviewRequestDto;
import com.example.etravel.review.dto.ReviewResponseDto;
import com.example.etravel.review.service.ReviewService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/reviews")
@RequiredArgsConstructor
public class ReviewController {

    private final ReviewService reviewService;

    @PostMapping
    public ResponseEntity<ReviewResponseDto> createReview(
            @Valid @RequestBody ReviewRequestDto requestDto,
            Authentication authentication) {
        String userEmail = authentication.getName();
        return new ResponseEntity<>(reviewService.createReview(userEmail, requestDto), HttpStatus.CREATED);
    }

    @GetMapping("/establishment/{establishmentId}")
    public ResponseEntity<List<ReviewResponseDto>> getReviewsByEstablishment(@PathVariable Long establishmentId) {
        return ResponseEntity.ok(reviewService.getReviewsForEstablishment(establishmentId));
    }

    @GetMapping("/establishment/{establishmentId}/average-rating")
    public ResponseEntity<Double> getAverageRating(@PathVariable Long establishmentId) {
        return ResponseEntity.ok(reviewService.getAverageRatingForEstablishment(establishmentId));
    }
}