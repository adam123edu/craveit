package se.edugrade.java25.recommendation.dto;

import java.util.List;

// message är null när AI:n har rangordnat, annars en text som frontend visar
public record RecommendationResponse(List<RankedRestaurant> recommendations, String message) {
}
