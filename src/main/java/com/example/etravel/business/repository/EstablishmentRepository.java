package com.example.etravel.business.repository;

import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.domain.EstablishmentType;
import com.example.etravel.destination.domain.City;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

@Repository
public interface EstablishmentRepository extends JpaRepository<Establishment, Long> {

    List<Establishment> findByCityId(Long cityId);

    List<Establishment> findByCity_IdAndType(Long cityId, EstablishmentType type);

    @Query("SELECT e FROM Establishment e WHERE e.owner.user.email = :ownerEmail")
    List<Establishment> findEstablishmentsByOwnerEmail(@Param("ownerEmail") String ownerEmail);

}
