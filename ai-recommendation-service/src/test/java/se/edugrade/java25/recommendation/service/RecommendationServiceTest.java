package se.edugrade.java25.recommendation.service;

import org.junit.jupiter.api.Test;
import se.edugrade.java25.recommendation.client.AiClientException;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;
import se.edugrade.java25.recommendation.model.RestaurantCatalog;
import tools.jackson.databind.ObjectMapper;
import tools.jackson.databind.json.JsonMapper;

import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class RecommendationServiceTest {

    private final ObjectMapper mapper = JsonMapper.builder().build();
    private final RestaurantCatalog catalog = new RestaurantCatalog();

    @Test
    void usesOwnNamesAndSetsRankInOrder() {
        String answer = "{\"recommendations\":[{\"restaurantId\":4,\"reason\":\"Bra curry\"},"
                + "{\"restaurantId\":2,\"reason\":\"Svensk husman\"}]}";
        RecommendationService service = new RecommendationService(prompt -> answer, catalog, mapper);

        RecommendationResponse response = service.recommend("mat");

        assertEquals(2, response.recommendations().size());
        assertEquals(1, response.recommendations().get(0).rank());
        assertEquals("Amazing Thai", response.recommendations().get(0).restaurantName());
        assertEquals(2, response.recommendations().get(1).rank());
        assertEquals("Kvarnen", response.recommendations().get(1).restaurantName());
    }

    @Test
    void dropsTheRestaurantsAiMadeUp() {
        String answer = "{\"recommendations\":[{\"restaurantId\":999,\"reason\":\"Påhittad\"},"
                + "{\"restaurantId\":3,\"reason\":\"Riktig\"}]}";
        RecommendationService service = new RecommendationService(prompt -> answer, catalog, mapper);

        RecommendationResponse response = service.recommend("ramen");

        assertEquals(1, response.recommendations().size());
        assertEquals("Ai Japansk Restaurang", response.recommendations().get(0).restaurantName());
    }

    @Test
    void triesAgainWhenTheFirstAnswerHasWrongFormat() {
        AtomicInteger calls = new AtomicInteger();
        RecommendationService service = new RecommendationService(prompt -> {
            if (calls.incrementAndGet() == 1) {
                return "Här är mina tips: Riche!";
            }
            return "```json\n{\"recommendations\":[{\"restaurantId\":1,\"reason\":\"Bra\"}]}\n```";
        }, catalog, mapper);

        RecommendationResponse response = service.recommend("fransk mat");

        assertEquals(2, calls.get());
        assertEquals(1, response.recommendations().size());
    }

    @Test
    void throwsWhenTheAnswerIsWrongEveryTime() {
        RecommendationService service = new RecommendationService(prompt -> "Jag vet inte", catalog, mapper);

        assertThrows(AiClientException.class, () -> service.recommend("mat"));
    }

    @Test
    void promptContainsTheQueryAndTheRestaurants() {
        RecommendationService service = new RecommendationService(prompt -> "{}", catalog, mapper);

        String prompt = service.buildPrompt("pizza i Uppsala");

        assertTrue(prompt.contains("pizza i Uppsala"));
        assertTrue(prompt.contains("Riche"));
    }

}
