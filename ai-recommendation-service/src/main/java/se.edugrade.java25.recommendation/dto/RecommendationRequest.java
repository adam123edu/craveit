package se.edugrade.java25.recommendation.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.util.List;

public record RecommendationRequest(
        @NotBlank(message = "query får inte vara tom")
        @Size(max = 300, message = "query får vara högst 300 tecken")
        String query,

        @NotBlank(message = "city får inte vara tom")
        String city,

        @NotNull(message = "maxPrice måste anges")
        @DecimalMin(value = "0.0", inclusive = false, message = "maxPrice måste vara större än noll")
        BigDecimal maxPrice,

        List<String> allergens

) {
}
