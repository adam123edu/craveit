package se.edugrade.java25.restaurant.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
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
}
