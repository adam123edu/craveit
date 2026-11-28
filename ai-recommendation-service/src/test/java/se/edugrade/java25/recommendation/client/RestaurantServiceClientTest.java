package se.edugrade.java25.recommendation.client;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;
import se.edugrade.java25.recommendation.dto.RestaurantSearchResponse;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.requestTo;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withServerError;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withSuccess;

class RestaurantServiceClientTest {

    private MockRestServiceServer server;
    private RestaurantServiceClient client;

    @BeforeEach
    void setUp() {
        RestClient.Builder builder = RestClient.builder().baseUrl("http://localhost:8080");
        server = MockRestServiceServer.bindTo(builder).build();
        client = new RestaurantServiceClient(builder.build());
    }

    @Test
    void returnsRestaurantsWithTheirDishes() {
        String json = """
                [
                  {
                    "id": 1,
                    "name": "Kvarnen",
                    "city": "Stockholm",
                    "address": "Tjärhovsgatan 4",
                    "category": "Svenskt",
                    "website": "https://kvarnen.com",
                    "rating": 4.2,
                    "imageUrl": "https://example.com/restaurant.jpg",
                    "dishes": [
                      {"id": 10, "name": "Köttbullar", "description": "Med potatismos", "price": 275.00, "imageUrl": "https://example.com/dish.jpg"}
                    ]
                  }
                ]
                """;

        server.expect(requestTo("http://localhost:8080/api/restaurants/search?city=Stockholm&maxPrice=280"))
                .andRespond(withSuccess(json, MediaType.APPLICATION_JSON));

        List<RestaurantSearchResponse> result = client.search("Stockholm", new BigDecimal("280"));

        assertEquals(1, result.size());
        assertEquals("Kvarnen", result.getFirst().name());
        assertEquals(new BigDecimal("4.2"), result.getFirst().rating());
        assertEquals(1, result.getFirst().dishes().size());
        assertEquals("Köttbullar", result.getFirst().dishes().getFirst().name());
        assertEquals("https://example.com/restaurant.jpg", result.getFirst().imageUrl());
        assertEquals("https://example.com/dish.jpg", result.getFirst().dishes().getFirst().imageUrl());
        server.verify();

    }

    @Test
    void throwsWhenRestaurantServiceFails() {
        server.expect(requestTo("http://localhost:8080/api/restaurants/search?city=Stockholm&maxPrice=280"))
                .andRespond(withServerError());

        assertThrows(RestaurantServiceException.class,
                () -> client.search("Stockholm", new BigDecimal("280")));
    }
}
