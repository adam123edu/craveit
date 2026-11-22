package se.edugrade.java25.recommendation.controller;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.http.MediaType;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import se.edugrade.java25.recommendation.client.AiClientException;
import se.edugrade.java25.recommendation.config.SecurityConfig;
import se.edugrade.java25.recommendation.dto.RankedRestaurant;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;
import se.edugrade.java25.recommendation.service.RecommendationService;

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

    // Låtsasversion av servicen, så testet bara prövar controllern
    @MockitoBean
    RecommendationService recommendationService;

    // Låtsasversion av JwtDecoder, så testet går utan att Keycloak är igång
    @MockitoBean
    JwtDecoder jwtDecoder;

    @Test
    void returnsTheRankedList() throws Exception {
        when(recommendationService.recommend("ramen")).thenReturn(
                new RecommendationResponse(List.of(new RankedRestaurant(1, 3L, "Ai Japansk Restaurang", "Bra ramen")), null));

        mockMvc.perform(post("/api/recommendations")
                        .contentType(MediaType.APPLICATION_JSON)
                        .with(jwt())
                        .content("{\"query\":\"ramen\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.recommendations[0].rank").value(1))
                .andExpect(jsonPath("$.recommendations[0].restaurantName").value("Ai Japansk Restaurang"));
    }

    @Test
    void emptyQueryGives400() throws Exception {
        mockMvc.perform(post("/api/recommendations")
                        .contentType(MediaType.APPLICATION_JSON)
                        .with(jwt())
                        .content("{\"query\":\"\"}"))
                .andExpect(status().isBadRequest());

        verifyNoInteractions(recommendationService);
    }

    @Test
    void aiFailureGives502() throws Exception {
        when(recommendationService.recommend(any())).thenThrow(new AiClientException("AI nere"));

        mockMvc.perform(post("/api/recommendations")
                        .contentType(MediaType.APPLICATION_JSON)
                        .with(jwt())
                        .content("{\"query\":\"ramen\"}"))
                .andExpect(status().isBadGateway());
    }
}