package se.edugrade.java25.restaurant.mapper;

import org.springframework.stereotype.Component;
import se.edugrade.java25.restaurant.dto.RestaurantResponse;
import se.edugrade.java25.restaurant.entity.Restaurant;

// Översätter Restaurant-entiteten till dess DTO
@Component
public class RestaurantMapper {

    // Restaurant (entiteten) -> RestaurantResponse (DTO), skickas som svar till klienten
    public RestaurantResponse toResponse(Restaurant restaurant) {
        return new RestaurantResponse(
                restaurant.getId(),
                restaurant.getName(),
                restaurant.getCity(),
                restaurant.getAddress(),
                restaurant.getCategory(),
                restaurant.getWebsite(),
                restaurant.getRating(),
                restaurant.getImageUrl()
        );
    }
}