package com.example.etravel.business.repository;

import com.example.etravel.auth.domain.User;
import com.example.etravel.business.domain.BusinessOwner;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;


@Repository
public interface BusinessOwnerRepository extends JpaRepository<BusinessOwner, Long> {
    Optional<BusinessOwner> findByTaxNumber(String taxNumber);

    Optional<BusinessOwner> findByUser(User user);
}
