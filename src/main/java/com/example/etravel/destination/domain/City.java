package com.example.etravel.destination.domain;


import com.example.etravel.business.domain.Establishment;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import lombok.AccessLevel;
import lombok.Data;
import lombok.experimental.FieldDefaults;

import java.util.List;

@Entity
@Table(name = "cities")
@FieldDefaults(level = AccessLevel.PRIVATE)
@Data
public class City {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    String name;
    String description;

    @ManyToOne
    Country country;

    @ElementCollection
    List<String> dominantLanguage;

    @OneToMany(mappedBy = "city", cascade = CascadeType.ALL)
    List<Monument> monuments;

    @OneToMany(mappedBy = "city")
    List<Establishment> establishments;
}
