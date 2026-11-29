package se.edugrade.java25.recommendation.dto;

import java.math.BigDecimal;
import java.util.List;

public record RestaurantSearchResponse(
        Long id,
        String name,
        String city,
        String address,
        String category,
        String website,
        BigDecimal rating,
        List<DishSearchResponse> dishes,
        String imageUrl
) {
}
