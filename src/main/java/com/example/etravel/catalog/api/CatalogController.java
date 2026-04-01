package com.example.etravel.catalog.api;

import com.example.etravel.catalog.currency.dto.CurrencyRateDto;
import com.example.etravel.catalog.currency.service.CurrencyService;
import com.example.etravel.catalog.weather.dto.WeatherDto;
import com.example.etravel.catalog.weather.service.WeatherService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/catalog")
@RequiredArgsConstructor
public class CatalogController {

    private final WeatherService weatherService;
    private final CurrencyService currencyService;

    @GetMapping("/weather")
    public ResponseEntity<WeatherDto> getWeather(@RequestParam String city) {
        return ResponseEntity.ok(weatherService.getWeatherForCity(city));
    }

    @GetMapping("/currency")
    public ResponseEntity<CurrencyRateDto> getCurrency(@RequestParam("target") String target) {
        return ResponseEntity.ok(currencyService.getExchangeRate(target));
    }

    // YENİ: Ölkəyə görə hazırki saat
    @GetMapping("/timezone")
    public ResponseEntity<Map<String, String>> getTimezone(@RequestParam String country) {
        String tz = currencyService.getTimezone(country);
        try {
            ZonedDateTime now = ZonedDateTime.now(ZoneId.of(tz));
            String time = now.format(DateTimeFormatter.ofPattern("HH:mm"));
            String date = now.format(DateTimeFormatter.ofPattern("dd MMM yyyy"));
            return ResponseEntity.ok(Map.of(
                    "timezone", tz,
                    "time", time,
                    "date", date,
                    "offset", now.getOffset().toString()
            ));
        } catch (Exception e) {
            return ResponseEntity.ok(Map.of("timezone", tz, "time", "--:--", "date", "", "offset", ""));
        }
    }
}