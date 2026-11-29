package se.edugrade.java25.recommendation.dto;

import java.math.BigDecimal;

public record DishSearchResponse(
        Long id,
        String name,
        String description,
        BigDecimal price,
        String imageUrl
) {
}
