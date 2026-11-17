package se.edugrade.java25.restaurant.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import se.edugrade.java25.restaurant.dto.RestaurantResponse;
import se.edugrade.java25.restaurant.entity.Restaurant;
import se.edugrade.java25.restaurant.mapper.RestaurantMapper;
import se.edugrade.java25.restaurant.repository.RestaurantRepository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

// Riktiga mappern används så att även DTO-innehållet kontrolleras.
class RestaurantServiceTest {

    private RestaurantRepository repository;
    private RestaurantService service;

    @BeforeEach
    void setUp() {
        repository = mock(RestaurantRepository.class);
        service = new RestaurantService(repository, new RestaurantMapper());
    }

    @Test
    void getAllReturnsMappedResponses() {
        Restaurant entity = new Restaurant("Testrestaurangen", "Stockholm", "Testgatan 1" ,"Italienskt",
                "https://example.com");
        entity.setRating(new BigDecimal("4.5"));
        entity.setId(10L);
        when(repository.findAll()).thenReturn(List.of(entity));

        assertEquals(List.of(new RestaurantResponse(10L, "Testrestaurangen", "Stockholm", "Testgatan 1", "Italienskt",
                "https://example.com", new BigDecimal("4.5"))), service.getAll());
    }

    @Test
    void getAllReturnsEmptyListWhenNoRowsExist() {
        when(repository.findAll()).thenReturn(List.of());

        assertTrue(service.getAll().isEmpty());
    }

    @Test
    void getByIdReturnsMappedResponse() {
        Restaurant entity = new Restaurant("Testrestaurangen", "Stockholm", "Testgatan 1", "Italienskt",
                "https://example.com");
        entity.setRating(new BigDecimal("4.5"));
        entity.setId(10L);
        when(repository.findById(10L)).thenReturn(Optional.of(entity));

        assertEquals(Optional.of(new RestaurantResponse(10L, "Testrestaurangen", "Stockholm", "Testgatan 1","Italienskt",
                "https://example.com",new BigDecimal("4.5"))), service.getById(10L));
    }

    @Test
    void getByIdReturnsEmptyWhenIdDoesNotExist() {
        when(repository.findById(99L)).thenReturn(Optional.empty());

        assertTrue(service.getById(99L).isEmpty());
    }

    @Test
    void getByCityReturnsStockholmRestaurants() {
        Restaurant restaurant = new Restaurant(
                "Test Stockholm",
                "Stockholm",
                "Testgatan 1",
                "Italienskt",
                "https://example.com"
        );
        restaurant.setId(1L);

        when(repository.findByCityIgnoreCase("Stockholm"))
                .thenReturn(List.of(restaurant));

        List<RestaurantResponse> result = service.getByCity("Stockholm");

        assertEquals(1, result.size());
        assertEquals("Stockholm", result.get(0).city());
        assertEquals("Test Stockholm", result.get(0).name());

        verify(repository).findByCityIgnoreCase("Stockholm");
    }

    @Test
    void getByCityReturnsUppsalaRestaurants() {
        Restaurant restaurant = new Restaurant(
                "Test Uppsala",
                "Uppsala",
                "Testgatan 2",
                "Svenskt",
                "https://example.com"
        );
        restaurant.setId(2L);

        when(repository.findByCityIgnoreCase("Uppsala"))
                .thenReturn(List.of(restaurant));

        List<RestaurantResponse> result = service.getByCity("Uppsala");

        assertEquals(1, result.size());
        assertEquals("Uppsala", result.get(0).city());
        assertEquals("Test Uppsala", result.get(0).name());

        verify(repository).findByCityIgnoreCase("Uppsala");
    }

    @Test
    void getByCityReturnsEmptyListForUnknownCity() {
        when(repository.findByCityIgnoreCase("Göteborg"))
                .thenReturn(List.of());

        List<RestaurantResponse> result = service.getByCity("Göteborg");

        assertTrue(result.isEmpty());

        verify(repository).findByCityIgnoreCase("Göteborg");
    }
}

