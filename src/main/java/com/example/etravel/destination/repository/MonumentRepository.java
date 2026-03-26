package com.example.etravel.destination.repository;

import com.example.etravel.destination.domain.Monument;
import com.example.etravel.destination.domain.MonumentType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface MonumentRepository extends JpaRepository<Monument, Long> {

    List<Monument> findByCityId (Long cityId);
    List<Monument> findByCityIdAndType(Long cityId, MonumentType type);
}
