package com.example.etravel.business.domain;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Data;
import lombok.experimental.FieldDefaults;

import java.util.List;

@Entity
@Table(name = "business_owners")
@FieldDefaults(level = AccessLevel.PRIVATE)
@Data
public class BusinessOwner {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    String companyName;
    String taxNumber;
    String contactPhone;

    @OneToMany(mappedBy = "owner", cascade = CascadeType.ALL)
    List<Establishment> establishments;

    @OneToMany(mappedBy = "businessOwner")
    List<Contract> contracts;
}