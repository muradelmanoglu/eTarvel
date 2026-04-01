package com.example.etravel.destination.domain;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.experimental.FieldDefaults;
import java.util.List;

@Entity
@Table(name = "countries")
@Data
@FieldDefaults(level = AccessLevel.PRIVATE)
@NoArgsConstructor
public class Country {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
            Long id;

    @Column(nullable = false, unique = true)
            String name;

    @Column(name = "iso_code")
    private String isoCode;

    @OneToMany(mappedBy = "country", cascade = CascadeType.ALL)
    private List<City> cities;

    @Column(name = "dominant_languages")
    private String dominantLanguages;

    @Column(name = "currency_code")
    private String currencyCode;
}