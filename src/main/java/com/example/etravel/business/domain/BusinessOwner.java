package com.example.etravel.business.domain;

import com.example.etravel.auth.domain.User;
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

    @OneToOne
    @JoinColumn(name = "user_id")
    User user;

    String companyName;
    String taxNumber;
    String contactPhone;

    @OneToMany(mappedBy = "owner", cascade = CascadeType.ALL)
    List<Establishment> establishments;

    @OneToMany(mappedBy = "businessOwner")
    List<Contract> contracts;
}