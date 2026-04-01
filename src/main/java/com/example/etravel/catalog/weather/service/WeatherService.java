package com.example.etravel.catalog.weather.service;

import com.example.etravel.catalog.weather.dto.WeatherDto;
import com.fasterxml.jackson.databind.JsonNode;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class WeatherService {

    @Value("${weather.api.url}")
    private String apiUrl;

    @Value("${weather.api.key}")
    private String apiKey;

    private final RestTemplate restTemplate = new RestTemplate();

    public WeatherDto getWeatherForCity(String cityName) {
        try {
            String url = String.format("%s?q=%s&appid=%s&units=metric", apiUrl, cityName, apiKey);

            JsonNode response = restTemplate.getForObject(url, JsonNode.class);

            if (response != null) {
                double temperature = response.path("main").path("temp").asDouble();
                int humidity = response.path("main").path("humidity").asInt();
                String condition = response.path("weather").get(0).path("main").asText();

                return new WeatherDto(cityName, temperature, condition, humidity);
            }
        } catch (Exception e) {
            System.err.println("Hava durumu çəkilərkən xəta: " + e.getMessage());
        }

        return new WeatherDto(cityName, 0.0, "Bilinmir", 0);
    }
}