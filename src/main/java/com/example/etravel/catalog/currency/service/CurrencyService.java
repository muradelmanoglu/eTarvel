package com.example.etravel.catalog.currency.service;

import com.example.etravel.catalog.currency.dto.CurrencyRateDto;
import com.fasterxml.jackson.databind.JsonNode;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.Map;

@Service
public class CurrencyService {

    private final RestTemplate restTemplate = new RestTemplate();

    private static final Map<String, Double> FALLBACK_RATES = new HashMap<>();
    static {
        FALLBACK_RATES.put("USD", 1.70);
        FALLBACK_RATES.put("EUR", 1.85);
        FALLBACK_RATES.put("GBP", 2.15);
        FALLBACK_RATES.put("TRY", 0.053);
        FALLBACK_RATES.put("ITL", 1.85); // İtaliya → EUR
        FALLBACK_RATES.put("AZN", 1.0);
    }

    public static final Map<String, String> COUNTRY_TIMEZONES = new HashMap<>();
    static {
        COUNTRY_TIMEZONES.put("Azərbaycan", "Asia/Baku");
        COUNTRY_TIMEZONES.put("Türkiyə",    "Europe/Istanbul");
        COUNTRY_TIMEZONES.put("İtaliya",    "Europe/Rome");
        COUNTRY_TIMEZONES.put("Fransa",     "Europe/Paris");
        COUNTRY_TIMEZONES.put("İspaniya",   "Europe/Madrid");
    }

    public CurrencyRateDto getExchangeRate(String targetCurrency) {
        String currency = (targetCurrency == null || targetCurrency.isBlank()) ? "USD" : targetCurrency.toUpperCase();


        try {
            String url = "https://open.er-api.com/v6/latest/AZN";
            JsonNode response = restTemplate.getForObject(url, JsonNode.class);

            if (response != null && response.has("rates")) {
                JsonNode rates = response.path("rates");

                if (currency.equals("AZN")) {
                    return new CurrencyRateDto("AZN", "AZN", 1.0, LocalDate.now());
                }

                if (rates.has(currency)) {
                    double aznPerCurrency = 1.0 / rates.path(currency).asDouble();
                    return new CurrencyRateDto("AZN", currency, Math.round(aznPerCurrency * 100.0) / 100.0, LocalDate.now());
                }
            }
        } catch (Exception e) {
            System.err.println("Currency API xətası: " + e.getMessage());
        }


        Double rate = FALLBACK_RATES.getOrDefault(currency, 1.70);
        return new CurrencyRateDto("AZN", currency, rate, LocalDate.now());
    }

    public String getTimezone(String countryName) {
        return COUNTRY_TIMEZONES.getOrDefault(countryName, "UTC");
    }
}