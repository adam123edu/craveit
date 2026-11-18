package se.edugrade.java25.recommendation.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record RecommendationRequest(
        @NotBlank(message = "query får inte vara tom")
        @Size(max = 300, message = "query får vara högst 300 tecken")
        String query
) {
}
