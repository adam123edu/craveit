package se.edugrade.java25.recommendation.client;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;
import se.edugrade.java25.recommendation.dto.RestaurantSearchResponse;

import java.math.BigDecimal;
import java.util.List;

@Component
public class RestaurantServiceClient {

    private final RestClient restaurantRestClient;
    public RestaurantServiceClient(RestClient restaurantRestClient) {
        this.restaurantRestClient = restaurantRestClient;
    }

    // hämtar resturanger i en stad som har rätter under max priset
    public List<RestaurantSearchResponse> search(String city, BigDecimal maxPrice) {
        try {
            return restaurantRestClient.get()
                    .uri(uriBuilder -> uriBuilder
                            .path("/api/restaurants/search")
                            .queryParam("city", city)
                            .queryParam("maxPrice", maxPrice)
                            .build())
                    .retrieve()
                    .body(new ParameterizedTypeReference<List<RestaurantSearchResponse>>() {});
        } catch (RestClientException e) {
            throw new RestaurantServiceException("Kunde inte hämta resturanger", e);
        }
    }
}
