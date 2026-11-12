package se.edugrade.java25.recommendation.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

// CORS-regler: vilken origin (frontend) som får läsa svaren från ai-recommendation-service i en webbläsare
@Configuration
public class WebMvcCorsConfig implements WebMvcConfigurer {

    // Frontendens origin när den körs lokalt med Vite
    static final String FRONTEND_ORIGIN = "http://localhost:5173";

    @Override
    public void addCorsMappings(CorsRegistry registry) {
        // Reglerna gäller alla adresser i tjänsten, till exempel /health
        registry.addMapping("/**")
                .allowedOrigins(FRONTEND_ORIGIN)
                // GET för att läsa, POST för att skicka en fråga till rekommendationerna
                .allowedMethods("GET", "POST")
                // Webbläsaren får spara svaret på en preflight i 1800 sekunder (30 minuter)
                .maxAge(1800);
    }
}