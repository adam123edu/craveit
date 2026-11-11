package se.edugrade.java25.recommendation.controller;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import se.edugrade.java25.recommendation.dto.RankedRestaurant;
import se.edugrade.java25.recommendation.dto.RecommendationRequest;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;

import java.util.List;

@RestController
@RequestMapping("/api/recommendations")
public class RecommendationController {

    @PostMapping
    public RecommendationResponse recommend(@RequestBody RecommendationRequest request) {
        RankedRestaurant first = new RankedRestaurant(1, 1L, "Burger House", "Good quality meat");
        RankedRestaurant second = new RankedRestaurant(2, 2L, "Sushi Life", "Cheaper options");

        return new RecommendationResponse(List.of(first, second));
    }
}
