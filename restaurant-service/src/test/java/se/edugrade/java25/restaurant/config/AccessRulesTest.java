package se.edugrade.java25.restaurant.config;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import se.edugrade.java25.restaurant.controller.HealthController;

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
    void loggedOutCannotCreateRestaurant() throws Exception {
        mvc.perform(post("/api/restaurants")).andExpect(status().isUnauthorized());
    }

    // GET på /api/dishes/1 är öppen, men att ändra kräver token, annars 401 (Unauthorized)
    @Test
    void loggedOutCannotChangeDish() throws Exception {
        mvc.perform(put("/api/dishes/1")).andExpect(status().isUnauthorized());
    }

    // En adress som inte står i SecurityConfig kräver token, annars 401 (Unauthorized)
    @Test
    void loggedOutCannotReadUnknownPath() throws Exception {
        mvc.perform(get("/api/admin")).andExpect(status().isUnauthorized());
    }
}