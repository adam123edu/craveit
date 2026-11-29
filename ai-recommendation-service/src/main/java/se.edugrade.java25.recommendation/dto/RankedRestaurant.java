package se.edugrade.java25.recommendation.dto;

import java.math.BigDecimal;
import java.util.List;

public record RankedRestaurant(
        int rank,
        Long restaurantId,
        String restaurantName,
        String city,
        String address,
        String category,
        String website,
        BigDecimal rating,
        List<DishSearchResponse> dishes,
        String reason,
        String imageUrl
) {
}
