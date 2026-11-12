package se.edugrade.java25.recommendation.dto;

public record RankedRestaurant(
        int rank,
        Long restaurantId,
        String restaurantName,
        String reason
) {
}
