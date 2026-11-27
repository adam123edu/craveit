package se.edugrade.java25.restaurant.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import se.edugrade.java25.restaurant.dto.RestaurantResponse;
import se.edugrade.java25.restaurant.entity.Restaurant;
import se.edugrade.java25.restaurant.mapper.RestaurantMapper;
import se.edugrade.java25.restaurant.repository.RestaurantRepository;
import se.edugrade.java25.restaurant.entity.Dish;
import se.edugrade.java25.restaurant.repository.DishRepository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

// Riktiga mappern används så att även DTO-innehållet kontrolleras.
class RestaurantServiceTest {

    private RestaurantRepository repository;
    private DishRepository dishRepository;
    private RestaurantService service;

    @BeforeEach
    void setUp() {
        repository = mock(RestaurantRepository.class);
        dishRepository = mock(DishRepository.class);

        service = new RestaurantService(
                repository,
                new RestaurantMapper(),
                dishRepository
        );
    }

    @Test
    void getAllReturnsMappedResponses() {
        Restaurant entity = new Restaurant("Testrestaurangen", "Stockholm", "Testgatan 1" ,"Italienskt",
                "https://example.com");
        entity.setRating(new BigDecimal("4.5"));
        entity.setId(10L);
        when(repository.findAll()).thenReturn(List.of(entity));

        assertEquals(List.of(new RestaurantResponse(10L, "Testrestaurangen", "Stockholm", "Testgatan 1", "Italienskt",
                "https://example.com", new BigDecimal("4.5"), null)), service.getAll());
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
                "https://example.com",new BigDecimal("4.5"), null)), service.getById(10L));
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

    // CRAVE-95: Combined restaurant search

    @Test
    void searchRestaurantsReturnsMatchingRestaurantsWithDishes() {
        Restaurant restaurant = new Restaurant(
                "Bella Italia", "Stockholm", "Testgatan 1",
                "Italian", "https://example.com"
        );
        restaurant.setId(1L);
        restaurant.setRating(new BigDecimal("4.7"));
        restaurant.setImageUrl("https://example.com/restaurant.jpg");

        Dish pasta = new Dish(
                "Pasta Carbonara", "Creamy pasta",
                new BigDecimal("150.00"), restaurant
        );
        pasta.setId(10L);

        Dish pizza = new Dish(
                "Margherita", "Classic pizza",
                new BigDecimal("200.00"), restaurant
        );
        pizza.setId(11L);

        when(dishRepository.findByCityAndMaxPrice(
                "Stockholm", new BigDecimal("250.00")
        )).thenReturn(List.of(pasta, pizza));

        var result = service.searchRestaurants(
                "Stockholm", new BigDecimal("250.00")
        );

        assertEquals(1, result.size());
        assertEquals("Bella Italia", result.getFirst().name());
        assertEquals("Stockholm", result.getFirst().city());
        assertEquals(0, new BigDecimal("4.7")
                .compareTo(result.getFirst().rating()));

        assertEquals("https://example.com/restaurant.jpg",
                result.getFirst().imageUrl());

        assertEquals(2, result.getFirst().dishes().size());
        assertEquals("Pasta Carbonara",
                result.getFirst().dishes().get(0).name());
        assertEquals("Margherita",
                result.getFirst().dishes().get(1).name());

        verify(dishRepository).findByCityAndMaxPrice(
                "Stockholm", new BigDecimal("250.00")
        );
    }

    @Test
    void searchRestaurantsGroupsDishesByRestaurant() {
        Restaurant italian = new Restaurant(
                "Bella Italia", "Stockholm", "Testgatan 1",
                "Italian", "https://example.com"
        );
        italian.setId(1L);

        Restaurant japanese = new Restaurant(
                "Sushi House", "Stockholm", "Testgatan 2",
                "Japanese", "https://example.com"
        );
        japanese.setId(2L);

        Dish pasta = new Dish(
                "Pasta", "Pasta dish",
                new BigDecimal("150.00"), italian
        );

        Dish pizza = new Dish(
                "Pizza", "Pizza dish",
                new BigDecimal("180.00"), italian
        );

        Dish sushi = new Dish(
                "Sushi", "Sushi dish",
                new BigDecimal("120.00"), japanese
        );

        when(dishRepository.findByCityAndMaxPrice(
                "Stockholm", new BigDecimal("200.00")
        )).thenReturn(List.of(pasta, sushi, pizza));

        var result = service.searchRestaurants(
                "Stockholm", new BigDecimal("200.00")
        );

        assertEquals(2, result.size());

        var italianResult = result.stream()
                .filter(r -> r.name().equals("Bella Italia"))
                .findFirst()
                .orElseThrow();

        var japaneseResult = result.stream()
                .filter(r -> r.name().equals("Sushi House"))
                .findFirst()
                .orElseThrow();

        assertEquals(2, italianResult.dishes().size());
        assertEquals(1, japaneseResult.dishes().size());
    }

    @Test
    void searchRestaurantsReturnsEmptyListWhenNoMatches() {
        when(dishRepository.findByCityAndMaxPrice(
                "Stockholm", new BigDecimal("50.00")
        )).thenReturn(List.of());

        var result = service.searchRestaurants(
                "Stockholm", new BigDecimal("50.00")
        );

        assertTrue(result.isEmpty());
    }

    @Test
    void searchRestaurantsTrimsCity() {
        service.searchRestaurants(
                "  Stockholm  ", new BigDecimal("250.00")
        );

        verify(dishRepository).findByCityAndMaxPrice(
                "Stockholm", new BigDecimal("250.00")
        );
    }

    @Test
    void searchRestaurantsRejectsInvalidParameters() {
        assertThrows(IllegalArgumentException.class,
                () -> service.searchRestaurants(
                        null, new BigDecimal("250.00")));

        assertThrows(IllegalArgumentException.class,
                () -> service.searchRestaurants(
                        "", new BigDecimal("250.00")));

        assertThrows(IllegalArgumentException.class,
                () -> service.searchRestaurants(
                        "   ", new BigDecimal("250.00")));

        assertThrows(IllegalArgumentException.class,
                () -> service.searchRestaurants(
                        "Stockholm", null));

        assertThrows(IllegalArgumentException.class,
                () -> service.searchRestaurants(
                        "Stockholm", new BigDecimal("-1.00")));

        verifyNoInteractions(dishRepository);
    }
}

