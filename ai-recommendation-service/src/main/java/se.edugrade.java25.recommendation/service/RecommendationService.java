package se.edugrade.java25.recommendation.service;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import se.edugrade.java25.recommendation.client.AiClient;
import se.edugrade.java25.recommendation.client.AiClientException;
import se.edugrade.java25.recommendation.client.RestaurantServiceClient;
import se.edugrade.java25.recommendation.dto.DishSearchResponse;
import se.edugrade.java25.recommendation.dto.RankedRestaurant;
import se.edugrade.java25.recommendation.dto.RecommendationRequest;
import se.edugrade.java25.recommendation.dto.RecommendationResponse;
import se.edugrade.java25.recommendation.dto.RestaurantSearchResponse;
import tools.jackson.core.JacksonException;
import tools.jackson.databind.ObjectMapper;

import java.math.BigDecimal;
import java.util.*;

@Service
public class RecommendationService {

    private static final Logger log = LoggerFactory.getLogger(RecommendationService.class);
    private static final int MAX_ATTEMPTS = 2;
    private static final int MAX_RESTAURANTS_TO_AI = 20;
    private static final int MAX_DISHES_PER_RESTAURANT = 10;
    private static final Set<String> DIETARY_CHOICES = Set.of("vegetariskt");

    private final AiClient aiClient;
    private final RestaurantServiceClient restaurantServiceClient;
    private final ObjectMapper objectMapper;

    public RecommendationService(AiClient aiClient,
                                 RestaurantServiceClient restaurantServiceClient,
                                 ObjectMapper objectMapper) {
        this.aiClient = aiClient;
        this.restaurantServiceClient = restaurantServiceClient;
        this.objectMapper = objectMapper;
    }

    // Hämtar restauranger från restaurant-service och låter AI:n välja ut de som passar.
    // Svarar inte AI:n visas restaurangerna ändå, sorterade på betyg men utan motivering
    public RecommendationResponse recommend(RecommendationRequest request) {
        List<RestaurantSearchResponse> restaurants =
                restaurantServiceClient.search(request.city(), request.maxPrice());

        if (restaurants.isEmpty()) {
            return new RecommendationResponse(List.of(), null);
        }

        try {
            return new RecommendationResponse(pickWithAi(request, restaurants), null);
        } catch (AiClientException e) {
            log.warn("AI-tjänsten svarade inte, visar restaurangerna utan AI-urval: {}", e.getMessage(), e);
            return new RecommendationResponse(withoutAi(restaurants), fallbackMessage(request));
        }
    }

    // Frågar AI:n och försöker igen en gång om svaret har fel format
    private List<RankedRestaurant> pickWithAi(RecommendationRequest request,
                                              List<RestaurantSearchResponse> restaurants) {
        List<RestaurantSearchResponse> forPrompt = limitForPrompt(restaurants);
        String prompt = buildPrompt(request, forPrompt);

        for (int attempt = 1; attempt <= MAX_ATTEMPTS; attempt++) {
            String answer = aiClient.ask(prompt);
            try {
                return parse(answer, forPrompt);
            } catch (IllegalArgumentException e) {
                log.warn("AI:ns svar hade fel format (försök {}): {}", attempt, e.getMessage());
            }
        }
        throw new AiClientException("AI-tjänsten svarade inte i rätt format");
    }

    // Alla restauranger sorterade på betyg, utan motivering från AI:n
    private List<RankedRestaurant> withoutAi(List<RestaurantSearchResponse> restaurants) {
        List<RankedRestaurant> result = new ArrayList<>();
        for (RestaurantSearchResponse r : sortByRating(restaurants)) {
            result.add(toRanked(r, result.size() + 1, r.dishes(), null));
        }
        return result;
    }

    // Utan AI:n görs ingen filtrering på önskemål eller allergener, det måste användaren få veta
    private String fallbackMessage(RecommendationRequest request) {
        String base = "AI-urvalet är inte tillgängligt just nu. Här är restaurangerna sorterade på betyg, "
                + "utan hänsyn till vad du sökte efter.";
        if (request.allergens() == null || request.allergens().isEmpty()) {
            return base;
        }
        return base + " Observera att rätterna inte är filtrerade på dina allergier eller kostval. "
                + "Kontrollera alltid med restaurangen.";
    }

    // Högst betyg först, lika betyg sorteras A-Ö. Saknas betyg hamnar restaurangen sist.
    private List<RestaurantSearchResponse> sortByRating(List<RestaurantSearchResponse> restaurants) {
        return restaurants.stream()
                .sorted(Comparator
                        .comparing(RestaurantSearchResponse::rating,
                                Comparator.nullsLast(Comparator.reverseOrder()))
                        .thenComparing(RestaurantSearchResponse::name))
                .toList();
    }

    // Prompten kostar per tecken och har en övre gräns, så vi skickar bara de högst
    // betygsatta restaurangerna och högst tio rätter från varje
    private List<RestaurantSearchResponse> limitForPrompt(List<RestaurantSearchResponse> restaurants) {
        return sortByRating(restaurants).stream()
                .limit(MAX_RESTAURANTS_TO_AI)
                .map(r -> {
                    if (r.dishes() == null || r.dishes().size() <= MAX_DISHES_PER_RESTAURANT) {
                        return r;
                    }
                    return new RestaurantSearchResponse(r.id(), r.name(), r.city(), r.address(),
                            r.category(), r.website(), r.rating(), spreadOverPrices(r.dishes()), r.imageUrl());
                })
                .toList();
    }

    // Väljer rätter med jämna mellanrum i prislistan, från billigast till dyrast, så att AI:n ser
    // både småsaker, huvudrätter och desserter. De tio billigaste blev mest tillbehör och desserter
    private List<DishSearchResponse> spreadOverPrices(List<DishSearchResponse> dishes) {
        List<DishSearchResponse> byPrice = dishes.stream()
                .sorted(Comparator.comparing(DishSearchResponse::price))
                .toList();
        List<DishSearchResponse> picked = new ArrayList<>();
        for (int i = 0; i < MAX_DISHES_PER_RESTAURANT; i++) {
            // Med 19 rätter blir det plats 0, 2, 4 ... 18, alltså var annan rätt
            int index = i * (byPrice.size() - 1) / (MAX_DISHES_PER_RESTAURANT - 1);
            picked.add(byPrice.get(index));
        }
        return picked;
    }

    private RankedRestaurant toRanked(RestaurantSearchResponse r, int rank,
                                      List<DishSearchResponse> dishes, String reason) {
        return new RankedRestaurant(rank, r.id(), r.name(), r.city(), r.address(),
                r.category(), r.website(), r.rating(), dishes, reason, r.imageUrl());
    }

    String buildPrompt(RecommendationRequest request, List<RestaurantSearchResponse> restaurants) {
        StringBuilder list = new StringBuilder();
        for (RestaurantSearchResponse r : restaurants) {
            list.append("- id ").append(r.id()).append(": ").append(r.name())
                    .append(" (").append(r.city()).append(", ").append(r.category()).append(")\n");
            if (r.dishes() != null) {
                for (DishSearchResponse d : r.dishes()) {
                    list.append("    rätt-id ").append(d.id()).append(": ").append(d.name())
                            .append(" ").append(d.price()).append(" kr");
                    if (d.description() != null && !d.description().isBlank()) {
                        list.append(" - ").append(d.description());
                    }
                    list.append("\n");
                }
            }
        }

        List<String> allergenList = request.allergens() == null ? List.<String>of()
                : request.allergens().stream()
                .filter(a -> !DIETARY_CHOICES.contains(a.toLowerCase()))
                .toList();

        List<String> dietaryList = request.allergens() == null ? List.<String>of()
                : request.allergens().stream()
                .filter(a -> DIETARY_CHOICES.contains(a.toLowerCase()))
                .toList();

        String allergens = allergenList.isEmpty() ? "inga angivna" : String.join(", ", allergenList);
        String dietary = dietaryList.isEmpty() ? "inga angivna" : String.join(", ", dietaryList);

        return """
                Du är en restaurangguide. Välj ut de restauranger i listan som passar användarens \
                önskemål. Välj högst 5. Rangordna dem inte, det gör vi själva.

                Regler:
                - Använd BARA restauranger och rätter ur listan nedan. Hitta aldrig på egna.
                - Välj också ut vilka av restaurangens rätter som passar önskemålet.
                - Allergener: listan nedan har bara rättens namn och beskrivning, inte ingredienser. \
                Välj bort rätter som uppenbart innehåller ett allergen användaren vill undvika. \
                Påstå aldrig att en rätt är fri från ett allergen.
                - Kostval: välj rätter som passar användarens kostval. Samma osäkerhet gäller här, \
                listan har bara namn och beskrivning.
                - Om ingen restaurang passar, svara med en tom lista.
                - Svara ENDAST med JSON, utan förklaringar och utan kodblock, i exakt detta format:
                {"recommendations":[{"restaurantId":1,"dishIds":[10,11],"reason":"kort motivering på svenska"}]}

                Restauranger och rätter:
                %s
                Användarens önskemål: %s
                Allergener att undvika: %s
                Kostval användaren vill ha: %s
                """.formatted(list, request.query(), allergens, dietary);
    }

    private List<RankedRestaurant> parse(String answer, List<RestaurantSearchResponse> restaurants) {
        // AI:n lägger ibland ```json runt svaret, så vi plockar ut allt mellan första { och sista }
        int start = answer.indexOf('{');
        int end = answer.lastIndexOf('}');
        if (start < 0 || end < start) {
            throw new IllegalArgumentException("Ingen JSON i svaret");
        }

        AiPicks picks;
        try {
            picks = objectMapper.readValue(answer.substring(start, end + 1), AiPicks.class);
        } catch (JacksonException e) {
            throw new IllegalArgumentException("Ogiltig JSON", e);
        }
        if (picks == null || picks.recommendations() == null) {
            throw new IllegalArgumentException("Fältet recommendations saknas");
        }

        // Plocka ut de restauranger AI:n valde, och kasta allt som inte finns i listan
        List<RestaurantSearchResponse> chosen = new ArrayList<>();
        List<AiPick> validPicks = new ArrayList<>();
        for (AiPick pick : picks.recommendations()) {
            Optional<RestaurantSearchResponse> found = restaurants.stream()
                    .filter(r -> r.id().equals(pick.restaurantId()))
                    .findFirst();
            if (found.isEmpty()) {
                continue; // AI:n hittade på en restaurang, den kastar vi
            }
            RestaurantSearchResponse restaurant = found.get();
            if (chosen.stream().noneMatch(r -> r.id().equals(restaurant.id()))) {
                chosen.add(restaurant);
                validPicks.add(pick);
            }
        }

        if (chosen.isEmpty() && !picks.recommendations().isEmpty()) {
            throw new IllegalArgumentException("Inget av förslagen fanns i listan");
        }

        // Vår kod bestämmer ordningen, inte AI:n
        List<RankedRestaurant> result = new ArrayList<>();
        for (RestaurantSearchResponse r : sortByRating(chosen)) {
            AiPick pick = validPicks.stream()
                    .filter(p -> p.restaurantId().equals(r.id()))
                    .findFirst()
                    .orElseThrow();
            result.add(toRanked(r, result.size() + 1, pickDishes(r, pick), pick.reason()));
        }
        return result;
    }

    // Bara rätter som AI:n valde och som faktiskt finns hos restaurangen
    private List<DishSearchResponse> pickDishes(RestaurantSearchResponse restaurant, AiPick pick) {
        if (restaurant.dishes() == null) {
            return List.of();
        }
        if (pick.dishIds() == null || pick.dishIds().isEmpty()) {
            return restaurant.dishes();
        }
        List<DishSearchResponse> chosen = restaurant.dishes().stream()
                .filter(d -> pick.dishIds().contains(d.id()))
                .toList();
        // Fanns inget av AI:ns rätt-id hos restaurangen visar vi dess rätter, inte ett tomt kort
        return chosen.isEmpty() ? restaurant.dishes() : chosen;
    }

    // Det vi förväntar oss att AI:n svarar med
    @JsonIgnoreProperties(ignoreUnknown = true)
    record AiPicks(List<AiPick> recommendations) {
    }

    @JsonIgnoreProperties(ignoreUnknown = true)
    record AiPick(Long restaurantId, List<Long> dishIds, String reason) {
    }
}