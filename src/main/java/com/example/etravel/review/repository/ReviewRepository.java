package com.example.etravel.review.repository;

import com.example.etravel.review.domain.Review;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ReviewRepository extends JpaRepository<Review, Long> {
    List<Review> findByEstablishmentId(Long establishmentId);
    List<Review> findByUserId(Long userId);
}