package se.edugrade.java25.recommendation.controller;

import org.junit.jupiter.api.Test;
import se.edugrade.java25.recommendation.dto.RecommendationRequest;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;

import static org.junit.jupiter.api.Assertions.assertEquals;

class RecommendationControllerTest {

    @Test
    void recommendReturnsRankedList() {
        RecommendationController controller = new RecommendationController();
        RecommendationResponse response = controller.recommend(new RecommendationRequest("hamburgare"));

        assertEquals(2, response.recommendations().size());
        assertEquals(1, response.recommendations().get(0).rank());

    }
}
