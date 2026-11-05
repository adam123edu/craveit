package se.edugrade.java25.restaurant.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HealthController {

    public record Health(String name, String status, int code) {
    }

    @GetMapping("/health")
    public Health health() {
        return new Health("restaurant-service", "UP", 200);
    }
}