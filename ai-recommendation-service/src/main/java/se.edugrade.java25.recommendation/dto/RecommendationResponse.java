package se.edugrade.java25.recommendation.dto;

import java.util.List;

public record RecommendationResponse(List<RankedRestaurant> recommendations) {
}
