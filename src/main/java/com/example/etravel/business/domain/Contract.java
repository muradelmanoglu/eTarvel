package com.example.etravel.business.domain;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Data;
import lombok.experimental.FieldDefaults;

import java.time.LocalDate;

@Entity
@Table(name = "contracts")
@FieldDefaults(level = AccessLevel.PRIVATE)
@Data
public class Contract {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
            Long id;
            String contractNumber;
            Double commissionPercentage;

         LocalDate startDate;
         LocalDate endDate;
         Boolean isActive;

    @ManyToOne
    @JoinColumn(name = "owner_id")
    BusinessOwner businessOwner;

    @OneToOne
    Establishment establishment;
}