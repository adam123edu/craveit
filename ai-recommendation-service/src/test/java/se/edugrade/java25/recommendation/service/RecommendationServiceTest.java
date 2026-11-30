package se.edugrade.java25.recommendation.service;

import org.junit.jupiter.api.Test;
import org.mockito.Mockito;
import se.edugrade.java25.recommendation.client.AiClient;
import se.edugrade.java25.recommendation.client.AiClientException;
import se.edugrade.java25.recommendation.client.RestaurantServiceClient;
import se.edugrade.java25.recommendation.dto.DishSearchResponse;
import se.edugrade.java25.recommendation.dto.RecommendationRequest;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;
import se.edugrade.java25.recommendation.dto.RestaurantSearchResponse;
import tools.jackson.databind.ObjectMapper;
import tools.jackson.databind.json.JsonMapper;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

class RecommendationServiceTest {

    private final ObjectMapper mapper = JsonMapper.builder().build();

    // Tre restauranger med olika betyg, så vi kan se att sorteringen fungerar
    private final RestaurantSearchResponse kvarnen = new RestaurantSearchResponse(
            2L, "Kvarnen", "Stockholm", "Tjärhovsgatan 4", "Svenskt", "https://kvarnen.com",
            new BigDecimal("4.2"),
            List.of(new DishSearchResponse(20L, "Köttbullar", "Med potatismos", new BigDecimal("275"), null)),
            null);

    private final RestaurantSearchResponse riche = new RestaurantSearchResponse(
            1L, "Riche", "Stockholm", "Birger Jarlsgatan 4", "Franskt", "https://riche.se",
            new BigDecimal("4.5"),
            List.of(new DishSearchResponse(10L, "Toast Skagen", "Med löjrom", new BigDecimal("315"), "https://example.com/dish.jpg"),
                    new DishSearchResponse(11L, "Biff Rydberg", null, new BigDecimal("545"), null)), "https://example.com/restaurant.jpg");

    private final RestaurantSearchResponse amazingThai = new RestaurantSearchResponse(
            4L, "Amazing Thai", "Uppsala", "Dragarbrunnsgatan 10", "Thailändskt", null,
            new BigDecimal("4.2"),
            List.of(new DishSearchResponse(40L, "Grön Curry", "Med jordnötter", new BigDecimal("199"), null)), null);

    private final List<RestaurantSearchResponse> allRestaurants = List.of(kvarnen, riche, amazingThai);

    private final RecommendationRequest request =
            new RecommendationRequest("mat", "Stockholm", new BigDecimal("300"), List.of());

    // Bygger en service med en låtsas-AI och en låtsasklient mot restaurant-service
    private RecommendationService serviceWith(AiClient aiClient, List<RestaurantSearchResponse> restaurants) {
        RestaurantServiceClient client = Mockito.mock(RestaurantServiceClient.class);
        when(client.search(any(), any())).thenReturn(restaurants);
        return new RecommendationService(aiClient, client, mapper);
    }

    @Test
    void sortsByRatingAndUsesOurOwnNames() {
        String answer = """
                {"recommendations":[
                  {"restaurantId":2,"dishIds":[20],"reason":"Svensk husman"},
                  {"restaurantId":1,"dishIds":[10],"reason":"Bra skagen"}
                ]}""";
        RecommendationService service = serviceWith(prompt -> answer, allRestaurants);

        RecommendationResponse response = service.recommend(request);

        // Riche har 4.5 och hamnar först, trots att AI:n nämnde Kvarnen först
        assertEquals(2, response.recommendations().size());
        assertEquals(1, response.recommendations().get(0).rank());
        assertEquals("Riche", response.recommendations().get(0).restaurantName());
        assertEquals(2, response.recommendations().get(1).rank());
        assertEquals("Kvarnen", response.recommendations().get(1).restaurantName());
        assertNull(response.message());
    }

    @Test
    void sortsEqualRatingsAlphabetically() {
        // Kvarnen och Amazing Thai har båda 4.2
        String answer = """
                {"recommendations":[
                  {"restaurantId":2,"dishIds":[],"reason":"Husman"},
                  {"restaurantId":4,"dishIds":[],"reason":"Curry"}
                ]}""";
        RecommendationService service = serviceWith(prompt -> answer, allRestaurants);

        RecommendationResponse response = service.recommend(request);

        assertEquals("Amazing Thai", response.recommendations().get(0).restaurantName());
        assertEquals("Kvarnen", response.recommendations().get(1).restaurantName());
    }

    @Test
    void dropsTheRestaurantsAiMadeUp() {
        String answer = """
                {"recommendations":[
                  {"restaurantId":999,"dishIds":[],"reason":"Påhittad"},
                  {"restaurantId":2,"dishIds":[20],"reason":"Riktig"}
                ]}""";
        RecommendationService service = serviceWith(prompt -> answer, allRestaurants);

        RecommendationResponse response = service.recommend(request);

        assertEquals(1, response.recommendations().size());
        assertEquals("Kvarnen", response.recommendations().get(0).restaurantName());
    }

    @Test
    void keepsOnlyTheDishesAiChose() {
        String answer = """
                {"recommendations":[{"restaurantId":1,"dishIds":[10],"reason":"Skagen"}]}""";
        RecommendationService service = serviceWith(prompt -> answer, allRestaurants);

        RecommendationResponse response = service.recommend(request);

        // Riche har två rätter, AI:n valde en
        assertEquals(1, response.recommendations().get(0).dishes().size());
        assertEquals("Toast Skagen", response.recommendations().get(0).dishes().get(0).name());
        assertEquals("https://example.com/restaurant.jpg", response.recommendations().get(0).imageUrl());
        assertEquals("https://example.com/dish.jpg", response.recommendations().get(0).dishes().get(0).imageUrl());
    }

    @Test
    void triesAgainWhenTheFirstAnswerHasWrongFormat() {
        AtomicInteger calls = new AtomicInteger();
        RecommendationService service = serviceWith(prompt -> {
            if (calls.incrementAndGet() == 1) {
                return "Här är mina tips: Riche!";
            }
            return "```json\n{\"recommendations\":[{\"restaurantId\":1,\"dishIds\":[],\"reason\":\"Bra\"}]}\n```";
        }, allRestaurants);

        RecommendationResponse response = service.recommend(request);

        assertEquals(2, calls.get());
        assertEquals(1, response.recommendations().size());
    }

    @Test
    void showsAllRestaurantsWhenTheAnswerIsWrongEveryTime() {
        RecommendationService service = serviceWith(prompt -> "Jag vet inte", allRestaurants);

        RecommendationResponse response = service.recommend(request);

        assertEquals(3, response.recommendations().size());
        assertNotNull(response.message());
    }

    @Test
    void showsAllRestaurantsSortedByRatingWhenAiIsDown() {
        RecommendationService service = serviceWith(prompt -> {
            throw new AiClientException("AI nere");
        }, allRestaurants);

        RecommendationResponse response = service.recommend(request);

        assertEquals(3, response.recommendations().size());
        assertEquals("Riche", response.recommendations().get(0).restaurantName());
        assertNull(response.recommendations().get(0).reason());
        assertNotNull(response.message());
    }

    @Test
    void returnsEmptyListWhenNoRestaurantsMatchTheFilters() {
        RecommendationService service = serviceWith(prompt -> "ska inte anropas", List.of());

        RecommendationResponse response = service.recommend(request);

        assertTrue(response.recommendations().isEmpty());
    }

    @Test
    void promptContainsTheQueryDishesAndAllergens() {
        RecommendationService service = serviceWith(prompt -> "{}", allRestaurants);
        RecommendationRequest withAllergens = new RecommendationRequest(
                "pizza", "Stockholm", new BigDecimal("300"), List.of("jordnötter"));

        String prompt = service.buildPrompt(withAllergens, allRestaurants);

        assertTrue(prompt.contains("pizza"));
        assertTrue(prompt.contains("Riche"));
        assertTrue(prompt.contains("Toast Skagen"));
        assertTrue(prompt.contains("jordnötter"));
    }

    @Test
    void separatesDietaryChoicesFromAllergens() {
        RecommendationService service = serviceWith(prompt -> "{}", allRestaurants);
        RecommendationRequest withBoth = new RecommendationRequest(
                "pizza", "Stockholm", new BigDecimal("300"), List.of("gluten", "vegetariskt"));

        String prompt = service.buildPrompt(withBoth, allRestaurants);

        // Vegetariskt är ett kostval, inte något AI:n ska välja bort
        assertTrue(prompt.contains("Allergener att undvika: gluten"));
        assertTrue(prompt.contains("Kostval användaren vill ha: vegetariskt"));
    }

    @Test
    void sendsDishesSpreadOverThePriceRange() {
        // 19 rätter från 10 till 190 kr. Var annan ska skickas, så plats 2 hoppas över
        List<DishSearchResponse> dishes = new ArrayList<>();
        for (int i = 0; i < 19; i++) {
            String name = i == 0 ? "Billigast" : i == 1 ? "Hoppas över" : i == 18 ? "Dyrast" : "Rätt " + i;
            dishes.add(new DishSearchResponse(100L + i, name, null, new BigDecimal(10 * (i + 1)), null));
        }
        RestaurantSearchResponse bigMenu = new RestaurantSearchResponse(
                5L, "Stor meny", "Stockholm", "Gatan 1", "Blandat", null, new BigDecimal("4.0"), dishes, null);

        // Låtsas-AI:n sparar prompten den får, så att vi kan se vilka rätter som skickades
        AtomicReference<String> sentPrompt = new AtomicReference<>();
        RecommendationService service = serviceWith(prompt -> {
            sentPrompt.set(prompt);
            return "{\"recommendations\":[]}";
        }, List.of(bigMenu));

        service.recommend(request);

        String prompt = sentPrompt.get();
        assertTrue(prompt.contains("Billigast"));
        assertTrue(prompt.contains("Dyrast"));
        assertFalse(prompt.contains("Hoppas över"));
        assertEquals(10, prompt.split("rätt-id").length - 1);
    }

    @Test
    void showsTheRestaurantsDishesWhenAiPicksOnlyUnknownDishes() {
        // Riche finns, men rätt 999 finns inte hos Riche
        String answer = """
                {"recommendations":[{"restaurantId":1,"dishIds":[999],"reason":"Gissade rätt"}]}""";
        RecommendationService service = serviceWith(prompt -> answer, allRestaurants);

        RecommendationResponse response = service.recommend(request);

        // Kortet ska inte bli tomt, Riches två rätter visas i stället
        assertEquals(2, response.recommendations().get(0).dishes().size());
    }
}