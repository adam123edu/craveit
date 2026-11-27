package se.edugrade.java25.restaurant.mapper;

import org.springframework.stereotype.Component;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.entity.Dish;

// Översätter Dish-entiteten till dess DTO
@Component
public class DishMapper {

    // Dish (entiteten) -> DishResponse (DTO), skickas som svar till klienten. Restaurangen skickas med som id och namn
    public DishResponse toResponse(Dish dish) {
        return new DishResponse(
                dish.getId(),
                dish.getRestaurant().getId(),
                dish.getRestaurant().getName(),
                dish.getName(),
                dish.getDescription(),
                dish.getPrice(),
                dish.getImageUrl()
        );
    }
}