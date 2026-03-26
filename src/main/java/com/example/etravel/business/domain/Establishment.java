package com.example.etravel.business.domain;

import com.example.etravel.destination.domain.City;
import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
public class Establishment {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;

    @Enumerated(EnumType.STRING)
    private EstablishmentType category;

    private Double commissionRate;

    @ManyToOne
    private City city;

    @ManyToOne
    private BusinessOwner owner;
}
