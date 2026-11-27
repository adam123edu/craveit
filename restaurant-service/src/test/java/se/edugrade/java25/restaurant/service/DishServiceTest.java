package se.edugrade.java25.restaurant.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.entity.Dish;
import se.edugrade.java25.restaurant.entity.Restaurant;
import se.edugrade.java25.restaurant.mapper.DishMapper;
import se.edugrade.java25.restaurant.repository.DishRepository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

// Riktiga mappern används så att även DTO-innehållet kontrolleras.
class DishServiceTest {

    private DishRepository repository;
    private DishService service;

    @BeforeEach
    void setUp() {
        repository = mock(DishRepository.class);
        service = new DishService(repository, new DishMapper());
    }

    @Test
    void getAllReturnsMappedResponses() {
        Restaurant restaurant = new Restaurant("Testrestaurangen", "Stockholm", "Testgatan 1", "Italienskt", "https://example.com");
        restaurant.setId(1L);
        Dish entity = new Dish("Pasta", "Pasta med tomatsås", new BigDecimal("129.00"), restaurant);
        entity.setId(10L);
        when(repository.findAll()).thenReturn(List.of(entity));

        assertEquals(List.of(new DishResponse(10L, 1L, "Testrestaurangen", "Pasta", "Pasta med tomatsås", new BigDecimal("129.00"), null)), service.getAll());
    }

    @Test
    void getAllReturnsEmptyListWhenNoRowsExist() {
        when(repository.findAll()).thenReturn(List.of());

        assertTrue(service.getAll().isEmpty());
    }

    @Test
    void getByIdReturnsMappedResponse() {
        Restaurant restaurant = new Restaurant("Testrestaurangen", "Stockholm", "Testgatan 1", "Italienskt", "https://example.com");
        restaurant.setId(1L);
        Dish entity = new Dish("Pasta", "Pasta med tomatsås", new BigDecimal("129.00"), restaurant);
        entity.setId(10L);
        when(repository.findById(10L)).thenReturn(Optional.of(entity));

        assertEquals(Optional.of(new DishResponse(10L, 1L, "Testrestaurangen", "Pasta","Pasta med tomatsås",  new BigDecimal("129.00"), null)), service.getById(10L));
    }

    @Test
    void getByIdReturnsEmptyWhenIdDoesNotExist() {
        when(repository.findById(99L)).thenReturn(Optional.empty());

        assertTrue(service.getById(99L).isEmpty());
    }

    @Test
    void searchByFiltersReturnsDishesWithinPriceRange() {
        Restaurant restaurant = new Restaurant(
                "Testrestaurangen",
                "Stockholm",
                "Testgatan 1",
                "Italienskt",
                "https://example.com"
        );
        restaurant.setId(1L);

        Dish dish = new Dish(
                "Pasta",
                "Pasta med tomatsås",
                new BigDecimal("129.00"),
                restaurant
        );
        dish.setId(10L);

        when(repository.searchByFilters(
                null,
                new BigDecimal("100.01"),
                new BigDecimal("200.00")
        )).thenReturn(List.of(dish));

        List<DishResponse> result = service.searchByFilters(
                null,
                new BigDecimal("100.01"),
                new BigDecimal("200.00")
        );

        assertEquals(1, result.size());
        assertEquals("Pasta", result.getFirst().name());
        assertEquals(new BigDecimal("129.00"), result.getFirst().price());

        verify(repository).searchByFilters(
                null,
                new BigDecimal("100.01"),
                new BigDecimal("200.00")
        );
    }

    @Test
    void searchByFiltersRejectsInvalidPriceRange() {
        BigDecimal minPrice = new BigDecimal("300.00");
        BigDecimal maxPrice = new BigDecimal("100.00");

        IllegalArgumentException exception = assertThrows(
                IllegalArgumentException.class,
                () -> service.searchByFilters(null, minPrice, maxPrice)
        );

        assertEquals(
                "Minimum price cannot be greater than maximum price",
                exception.getMessage()
        );

        verifyNoInteractions(repository);
    }

    @Test
    void searchByFiltersRejectsNegativeMinimumPrice() {
        BigDecimal minPrice = new BigDecimal("-50.00");

        IllegalArgumentException exception = assertThrows(
                IllegalArgumentException.class,
                () -> service.searchByFilters(null, minPrice, null)
        );

        assertEquals(
                "Minimum price cannot be negative",
                exception.getMessage()
        );

        verifyNoInteractions(repository);
    }

    @Test
    void searchByFiltersRejectsNegativeMaximumPrice() {
        BigDecimal maxPrice = new BigDecimal("-100.00");

        IllegalArgumentException exception = assertThrows(
                IllegalArgumentException.class,
                () -> service.searchByFilters(null, null, maxPrice)
        );

        assertEquals(
                "Maximum price cannot be negative",
                exception.getMessage()
        );

        verifyNoInteractions(repository);
    }

    @Test
    void searchByFiltersNormalizesBlankSearchTerm() {
        when(repository.searchByFilters(
                null,
                null,
                new BigDecimal("100.00")
        )).thenReturn(List.of());

        List<DishResponse> results = service.searchByFilters(
                "   ",
                null,
                new BigDecimal("100.00")
        );

        assertTrue(results.isEmpty());

        verify(repository).searchByFilters(
                null,
                null,
                new BigDecimal("100.00")
        );
    }
}

