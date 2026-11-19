package se.edugrade.java25.restaurant.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import se.edugrade.java25.restaurant.dto.RestaurantResponse;
import se.edugrade.java25.restaurant.service.RestaurantService;
import org.springframework.web.bind.annotation.RequestParam;
import se.edugrade.java25.restaurant.dto.RestaurantSearchResponse;
import java.math.BigDecimal;
import org.springframework.web.bind.annotation.ExceptionHandler;

import java.util.List;

@RestController
@RequestMapping("/api/restaurants")
public class RestaurantController {

    private final RestaurantService restaurantService;

    public RestaurantController(RestaurantService restaurantService) {
        this.restaurantService = restaurantService;
    }

    @GetMapping
    public List<RestaurantResponse> getAll(
            @RequestParam(required = false) String city
    ) {
        if (city == null || city.isBlank()) {
            return restaurantService.getAll();
        }

        return restaurantService.getByCity(city.trim());
    }

    @GetMapping("/search")
    public List<RestaurantSearchResponse> searchRestaurants(
            @RequestParam String city,
            @RequestParam BigDecimal maxPrice
    ) {
        return restaurantService.searchRestaurants(city, maxPrice);
    }

    @GetMapping("/{id}")
    public ResponseEntity<RestaurantResponse> getById(@PathVariable Long id) {
        return ResponseEntity.of(restaurantService.getById(id));
    }

    @ExceptionHandler(IllegalArgumentException.class)
    public ResponseEntity<String> handleInvalidSearch(
            IllegalArgumentException ex
    ) {
        return ResponseEntity.badRequest().body(ex.getMessage());
    }
}
