package com.example.etravel.tour.repository;

import com.example.etravel.tour.domain.TourPackage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TourRepository extends JpaRepository<TourPackage, Long> {
    List<TourPackage> findByCityId(Long cityId);

    @Query("SELECT t FROM TourPackage t WHERE t.manager.email = :managerEmail")
    List<TourPackage> findToursByManagerEmail(@Param("managerEmail") String managerEmail);
}