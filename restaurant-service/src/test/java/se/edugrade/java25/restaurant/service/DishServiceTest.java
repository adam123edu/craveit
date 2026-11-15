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

        assertEquals(List.of(new DishResponse(10L, 1L, "Testrestaurangen", "Pasta", "Pasta med tomatsås", new BigDecimal("129.00"))), service.getAll());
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

        assertEquals(Optional.of(new DishResponse(10L, 1L, "Testrestaurangen", "Pasta","Pasta med tomatsås",  new BigDecimal("129.00"))), service.getById(10L));
    }

    @Test
    void getByIdReturnsEmptyWhenIdDoesNotExist() {
        when(repository.findById(99L)).thenReturn(Optional.empty());

        assertTrue(service.getById(99L).isEmpty());
    }
}

