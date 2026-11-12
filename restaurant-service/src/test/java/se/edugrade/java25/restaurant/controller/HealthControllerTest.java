package se.edugrade.java25.restaurant.controller;


import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import se.edugrade.java25.restaurant.config.SecurityConfig;


import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.options;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

// SecurityConfig importeras, så att testet går igenom samma säkerhetsregler som appen
@WebMvcTest(HealthController.class)
@Import(SecurityConfig.class)
public class HealthControllerTest {

    @Autowired
    private MockMvc mockMvc;

    // Låtsasversion av JwtDecoder i testet, så att testerna går att köra utan att Keycloak är igång
    @MockitoBean
    private JwtDecoder jwtDecoder;

    @Test
    void healthReturnsUp() throws Exception {
        mockMvc.perform(get("/health"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.name").value("restaurant-service"))
                .andExpect(jsonPath("$.status").value("UP"))
                .andExpect(jsonPath("$.code").value(200));
    }

    // Kontrollerar att frontenden på localhost:5173 får läsa svaret från /health (CORS)
    @Test
    void healthAllowsFrontendOrigin() throws Exception {
        mockMvc.perform(get("/health").header("Origin", "http://localhost:5173"))
                .andExpect(status().isOk())
                .andExpect(header().string("Access-Control-Allow-Origin", "http://localhost:5173"));
    }

    // En annan origin än frontenden nekas med 403 (Forbidden)
    @Test
    void healthRejectsUnknownOrigin() throws Exception {
        mockMvc.perform(get("/health").header("Origin", "https://not-the-frontend.example"))
                .andExpect(status().isForbidden());
    }

    // Preflight: webbläsaren frågar med OPTIONS innan den skickar ett anrop med token. Frågan har ingen token och ska ändå ge 200 (OK)
    @Test
    void preflightFromFrontendIsAllowedWithoutToken() throws Exception {
        mockMvc.perform(options("/health")
                        .header("Origin", "http://localhost:5173")
                        .header("Access-Control-Request-Method", "GET")
                        .header("Access-Control-Request-Headers", "Authorization"))
                .andExpect(status().isOk())
                .andExpect(header().string("Access-Control-Allow-Origin", "http://localhost:5173"))
                .andExpect(header().string("Access-Control-Allow-Methods", "GET"));
    }
}