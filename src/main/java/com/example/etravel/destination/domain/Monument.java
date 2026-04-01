package com.example.etravel.destination.domain;

import jakarta.persistence.*;
import jdk.jfr.Enabled;
import lombok.Data;

@Entity
@Data
public class Monument {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String history;

    @Enumerated(EnumType.STRING)
    private MonumentType type;

    @ManyToOne
    private City city;

    private String imageUrl;
    private Double latitude;
    private Double longitude;

}
