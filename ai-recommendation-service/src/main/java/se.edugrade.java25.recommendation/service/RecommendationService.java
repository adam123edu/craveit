package se.edugrade.java25.recommendation.service;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import se.edugrade.java25.recommendation.client.AiClient;
import se.edugrade.java25.recommendation.client.AiClientException;
import se.edugrade.java25.recommendation.dto.RankedRestaurant;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;
import se.edugrade.java25.recommendation.model.RestaurantCatalog;
import se.edugrade.java25.recommendation.model.RestaurantOption;
import tools.jackson.core.JacksonException;
import tools.jackson.databind.ObjectMapper;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class RecommendationService {

    private static final Logger log = LoggerFactory.getLogger(RecommendationService.class);
    private static final int MAX_ATTEMPTS = 2;

    private final AiClient aiClient;
    private final RestaurantCatalog catalog;
    private final ObjectMapper objectMapper;

    public RecommendationService(AiClient aiClient, RestaurantCatalog catalog, ObjectMapper objectMapper) {
        this.aiClient = aiClient;
        this.catalog = catalog;
        this.objectMapper = objectMapper;
    }

    // Ber AI:n rangordna. Svarar AI:n inte visas restaurangerna utan rangordning, i stället för 502 (Bad Gateway)
    public RecommendationResponse recommend(String query) {
        try {
            return new RecommendationResponse(rankWithAi(query), null);
        } catch (AiClientException e) {
            log.warn("AI-tjänsten svarade inte, visar restauranger utan rangordning: {}", e.getMessage());
            return new RecommendationResponse(withoutRanking(),
                    "AI-rangordningen är inte tillgänglig just nu. Här är restaurangerna utan rangordning.");
        }
    }

    // Frågar AI:n och försöker igen en gång om svaret har fel format
    private List<RankedRestaurant> rankWithAi(String query) {
        String prompt = buildPrompt(query);

        for (int attempt = 1; attempt <= MAX_ATTEMPTS; attempt++) {
            String answer = aiClient.ask(prompt);
            try {
                return parse(answer);
            } catch (IllegalArgumentException e) {
                log.warn("AI:ns svar hade fel format (försök {}): {}", attempt, e.getMessage());
            }
        }
        throw new AiClientException("AI-tjänsten svarade inte i rätt format");
    }

    // Alla restauranger i listans ordning, utan motivering från AI:n
    private List<RankedRestaurant> withoutRanking() {
        List<RankedRestaurant> result = new ArrayList<>();
        for (RestaurantOption restaurant : catalog.all()) {
            result.add(new RankedRestaurant(result.size() + 1, restaurant.id(), restaurant.name(), null));
        }
        return result;
    }

    String buildPrompt(String query) {
        StringBuilder list = new StringBuilder();
        for (RestaurantOption r : catalog.all()) {
            list.append("- id ").append(r.id()).append(": ").append(r.name())
                    .append(" (").append(r.city()).append(", ").append(r.category()).append(")");
            if (!r.menu().isBlank()) {
                list.append(". Meny: ").append(r.menu());
            }
            list.append("\n");
        }

        return """
                Du är en restaurangguide. Välj de restauranger i listan som bäst passar \
                användarens önskemål och rangordna dem, bästa först. Välj högst 3.
                
                Regler:
                - Använd BARA restauranger ur listan nedan. Hitta aldrig på egna restauranger, rätter, priser eller recensioner.
                - Priser är i kronor. Om användaren anger en budget, nämn bara rätter som kostar under budgeten.
                - Saknas meny för en restaurang, gissa inte på rätter eller priser. Gå då på kategori.
                - Om ingen restaurang passar, svara med en tom lista.
                - Svara ENDAST med JSON, utan förklaringar och utan kodblock, i exakt detta format:
                {"recommendations":[{"restaurantId":1,"reason":"kort motivering på svenska"}]}
                
                Restauranger:
                %s
                Användarens önskemål: %s
                """.formatted(list, query);
    }

    private List<RankedRestaurant> parse(String answer) {
// AI:n lägger ibland ```json runt svaret, så vi plockar ut allt mellan första { och sista
        int start = answer.indexOf('{');
        int end = answer.lastIndexOf('}');
        if (start < 0 || end < start) {
            throw new IllegalArgumentException("Ingen json i svaret");
        }

        AiRanking ranking;
        try {
            ranking = objectMapper.readValue(answer.substring(start, end + 1), AiRanking.class);
        } catch (JacksonException e) {
            throw new IllegalArgumentException("Ogiltig JSON", e);
        }
        if (ranking == null || ranking.recommendations() == null) {
            throw new IllegalArgumentException("Fältet recommendations saknas");
        }

        List<RankedRestaurant> result = new ArrayList<>();
        for (AiPick pick : ranking.recommendations()) {
            Optional<RestaurantOption> found = catalog.all().stream()
                    .filter(r -> r.id().equals(pick.restaurantId()))
                    .findFirst();
            if (found.isEmpty()) {
                continue; // AI:n hittade på en restaurang, den kastar vi
            }
            RestaurantOption restaurant = found.get();
            boolean alreadyAdded = result.stream().anyMatch(r -> r.restaurantId().equals(restaurant.id()));
            if (!alreadyAdded) {
                result.add(new RankedRestaurant(result.size() + 1, restaurant.id(), restaurant.name(), pick.reason()));
            }
        }

        if (result.isEmpty() && !ranking.recommendations().isEmpty()) {
            throw new IllegalArgumentException("Inget av förslagen fanns i listan");
        }
        return result;
    }

    // Det vi förväntar oss att AI:n svarar med
    @JsonIgnoreProperties(ignoreUnknown = true)
    record AiRanking(List<AiPick> recommendations) {
    }

    @JsonIgnoreProperties(ignoreUnknown = true)
    record AiPick(Long restaurantId, String reason) {
    }
}
