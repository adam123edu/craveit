package se.edugrade.java25.restaurant.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.service.DishService;
import java.math.BigDecimal;
import org.springframework.web.bind.annotation.ExceptionHandler;

import java.util.List;

@RestController
@RequestMapping("/api/dishes")
public class DishController {

    private final DishService dishService;

    public DishController(DishService dishService) {
        this.dishService = dishService;
    }

    @GetMapping
    public List<DishResponse> getAll() {
        return dishService.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<DishResponse> getById(@PathVariable Long id) {
        return ResponseEntity.of(dishService.getById(id));
    }

    // Search dishes by name and/or price range
    @GetMapping("/search")
    public List<DishResponse> searchDish(
            @RequestParam(required = false) String dishName,
            @RequestParam(required = false) BigDecimal minPrice,
            @RequestParam(required = false) BigDecimal maxPrice
    ) {
        return dishService.searchByFilters(dishName, minPrice, maxPrice);
    }

    @ExceptionHandler(IllegalArgumentException.class)
    public ResponseEntity<String> handleInvalidPrice(IllegalArgumentException ex) {
        return ResponseEntity.badRequest().body(ex.getMessage());
    }
}
