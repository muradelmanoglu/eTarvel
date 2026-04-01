package com.example.etravel.catalog.currency.dto;

import java.time.LocalDate;

public record CurrencyRateDto(
        String baseCurrency,
        String targetCurrency,
        Double exchangeRate,
        LocalDate lastUpdated
) {}