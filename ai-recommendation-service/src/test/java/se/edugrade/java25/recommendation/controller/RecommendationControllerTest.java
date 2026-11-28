package se.edugrade.java25.recommendation.controller;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.http.MediaType;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import se.edugrade.java25.recommendation.client.RestaurantServiceException;
import se.edugrade.java25.recommendation.config.SecurityConfig;
import se.edugrade.java25.recommendation.dto.DishSearchResponse;
import se.edugrade.java25.recommendation.dto.RankedRestaurant;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;
import se.edugrade.java25.recommendation.service.RecommendationService;

import java.math.BigDecimal;
import java.util.List;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@WebMvcTest(RecommendationController.class)
@Import(SecurityConfig.class)
class RecommendationControllerTest {

    @Autowired
    MockMvc mockMvc;

    @MockitoBean
    RecommendationService recommendationService;

    // Låtsasversion av JwtDecoder, så testet går utan att Keycloak är igång
    @MockitoBean
    JwtDecoder jwtDecoder;

    private static final String VALID_BODY = """
            {"query":"ramen","city":"Uppsala","maxPrice":200,"allergens":[]}""";

    @Test
    void returnsTheRankedList() throws Exception {
        RankedRestaurant restaurant = new RankedRestaurant(
                1, 3L, "Ai Japansk Restaurang", "Uppsala", "Kungsgatan 1", "Ramen",
                "https://example.com", new BigDecimal("4.3"),
                List.of(new DishSearchResponse(30L, "Shoyu Ramen", null, new BigDecimal("129"), "https://example.com/dish.jpg")),
                "Bra ramen","https://example.com/restaurant.jpg");

        when(recommendationService.recommend(any()))
                .thenReturn(new RecommendationResponse(List.of(restaurant), null));

        mockMvc.perform(post("/api/recommendations")
                        .contentType(MediaType.APPLICATION_JSON)
                        .with(jwt())
                        .content(VALID_BODY))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.recommendations[0].rank").value(1))
                .andExpect(jsonPath("$.recommendations[0].restaurantName").value("Ai Japansk Restaurang"))
                .andExpect(jsonPath("$.recommendations[0].rating").value(4.3))
                .andExpect(jsonPath("$.recommendations[0].dishes[0].name").value("Shoyu Ramen"))
                .andExpect(jsonPath("$.recommendations[0].imageUrl").value("https://example.com/restaurant.jpg"))
                .andExpect(jsonPath("$.recommendations[0].dishes[0].imageUrl").value("https://example.com/dish.jpg"));
    }

    @Test
    void emptyQueryGives400() throws Exception {
        mockMvc.perform(post("/api/recommendations")
                        .contentType(MediaType.APPLICATION_JSON)
                        .with(jwt())
                        .content("""
                                {"query":"","city":"Uppsala","maxPrice":200,"allergens":[]}"""))
                .andExpect(status().isBadRequest());

        verifyNoInteractions(recommendationService);
    }

    @Test
    void missingCityGives400() throws Exception {
        mockMvc.perform(post("/api/recommendations")
                        .contentType(MediaType.APPLICATION_JSON)
                        .with(jwt())
                        .content("""
                                {"query":"ramen","maxPrice":200,"allergens":[]}"""))
                .andExpect(status().isBadRequest());

        verifyNoInteractions(recommendationService);
    }

    @Test
    void restaurantServiceFailureGives502() throws Exception {
        when(recommendationService.recommend(any()))
                .thenThrow(new RestaurantServiceException("Restaurant-service nere", null));

        mockMvc.perform(post("/api/recommendations")
                        .contentType(MediaType.APPLICATION_JSON)
                        .with(jwt())
                        .content(VALID_BODY))
                .andExpect(status().isBadGateway());
    }
}