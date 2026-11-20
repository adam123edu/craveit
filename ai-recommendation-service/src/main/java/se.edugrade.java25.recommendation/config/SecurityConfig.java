package se.edugrade.java25.recommendation.config;

import java.util.List;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

// Säkerhetsregler för ai-recommendation-service. Tjänsten är en resource server: den kontrollerar token från Keycloak, men loggar inte in någon själv
@Configuration
public class SecurityConfig {

    @Bean
    SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        return http
                // Vem får göra vad, reglerna läses uppifrån och ner
                .authorizeHttpRequests(auth -> auth
                        // Hälsokontrollen är öppen, så att frontenden kan visa om tjänsten lever
                        .requestMatchers(HttpMethod.GET, "/health").permitAll()
                        // Allt annat kräver en giltig token, annars 401 (Unauthorized), till exempel AI-sökningen
                        .anyRequest().authenticated())
                // Token kontrolleras mot Keycloak, med issuer-uri i application.yaml
                .oauth2ResourceServer(oauth -> oauth.jwt(Customizer.withDefaults()))
                // Token skickas i en header i varje anrop, så ingen session sparas och inget CSRF-skydd behövs
                .sessionManagement(s -> s.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
                .csrf(csrf -> csrf.disable())
                // CORS kontrolleras före reglerna ovan, med corsConfigurationSource nedan
                .cors(cors -> {})
                .build();
    }

    // Frontenden körs på en annan port, så webbläsaren behöver lov att anropa tjänsten och skicka Authorization-headern
    @Bean
    CorsConfigurationSource corsConfigurationSource(@Value("${app.frontend-url}") String frontendUrl) {
        CorsConfiguration config = new CorsConfiguration();
        config.setAllowedOrigins(List.of(frontendUrl));
        // GET för hälsokontrollen, POST för att skicka en fråga till rekommendationerna
        config.setAllowedMethods(List.of("GET", "POST"));
        config.setAllowedHeaders(List.of("Authorization", "Content-Type"));
        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        // Reglerna gäller alla adresser i tjänsten, till exempel /health
        source.registerCorsConfiguration("/**", config);
        return source;
    }
}