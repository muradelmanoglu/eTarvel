package com.example.etravel.business.repository;

import com.example.etravel.business.domain.Contract;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface  ContractRepository extends JpaRepository<Contract,Long> {

    Optional<Contract> findByEstablishmentIdAndIsActiveTrue(Long establishmentId);

    List<Contract> findByBusinessOwnerId(Long ownerId);

}
