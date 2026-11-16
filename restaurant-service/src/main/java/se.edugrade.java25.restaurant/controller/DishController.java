package se.edugrade.java25.restaurant.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.service.DishService;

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

    // Find dishes that contain the search word, ignoring uppercase and lowercase letters.
    @GetMapping("/search")
    public List<DishResponse> searchDish(@RequestParam String dishName) {
        return dishService.searchDish(dishName);
    }
}
