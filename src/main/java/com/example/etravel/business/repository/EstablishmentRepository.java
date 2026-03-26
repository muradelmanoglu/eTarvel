package com.example.etravel.business.repository;

import com.example.etravel.business.domain.Establishment;
import com.example.etravel.business.domain.EstablishmentType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Arrays;
import java.util.List;

@Repository
public interface EstablishmentRepository extends JpaRepository<Establishment,Long> {

    List<Establishment> findByCityId(Long cityId);

    List<Establishment> findByOwnerId(Long ownerId);

    List<Establishment> findByCityIdAndCategory (Long cityId, EstablishmentType category);
}
