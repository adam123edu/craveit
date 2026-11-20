package se.edugrade.java25.recommendation.config;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import se.edugrade.java25.recommendation.controller.HealthController;

// Ett test per regel i SecurityConfig, utan att Keycloak är igång
@WebMvcTest(HealthController.class)
@Import(SecurityConfig.class)
class AccessRulesTest {

    @Autowired
    MockMvc mvc;

    // Låtsasversion av JwtDecoder i testet, så att testerna går att köra utan att Keycloak är igång
    @MockitoBean
    JwtDecoder jwtDecoder;

    @Test
    void anyoneCanReadHealth() throws Exception {
        mvc.perform(get("/health")).andExpect(status().isOk());
    }

    // Anrop utan token nekas med 401 (Unauthorized)
    @Test
    void loggedOutCannotAskForRecommendations() throws Exception {
        mvc.perform(post("/api/recommendations")).andExpect(status().isUnauthorized());
    }
}