package se.edugrade.java25.restaurant.mapper;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.entity.Dish;
import se.edugrade.java25.restaurant.entity.Restaurant;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

// Enhetstest för DishMapper, utan Spring och utan databas
class DishMapperTest {

    private DishMapper dishMapper;

    @BeforeEach
    void setUp() {
        dishMapper = new DishMapper();
    }

    // Kontrollerar att DishResponse får maträttens fält och restaurangens id och namn
    @Test
    void toResponseCopiesDishAndRestaurant() {
        Restaurant restaurant = new Restaurant("Testrestaurangen", "Stockholm", "Testgatan 1",
                "Amerikanskt", "https://example.com");
        restaurant.setId(1L);
        Dish dish = new Dish("Cheeseburger", "Cheeseburgare med ost och pommes", new BigDecimal("129.00"), restaurant);
        dish.setId(10L);

        dish.setImageUrl("https://example.com/dish.jpg");


        DishResponse response = dishMapper.toResponse(dish);

        assertEquals(10L, response.id());
        assertEquals(1L, response.restaurantId());
        assertEquals("Testrestaurangen", response.restaurantName());
        assertEquals("Cheeseburger", response.name());
        assertEquals("Cheeseburgare med ost och pommes", response.description());
        assertEquals(new BigDecimal("129.00"), response.price());
        assertEquals("https://example.com/dish.jpg", response.imageUrl());
    }
}