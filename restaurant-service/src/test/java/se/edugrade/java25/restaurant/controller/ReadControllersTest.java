package se.edugrade.java25.restaurant.controller;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import se.edugrade.java25.restaurant.config.SecurityConfig;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.dto.RestaurantResponse;
import se.edugrade.java25.restaurant.service.DishService;
import se.edugrade.java25.restaurant.service.RestaurantService;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import static org.mockito.Mockito.*;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

// Samma säkerhetsregler som i appen, men utan databas eller Keycloak-server.
@WebMvcTest({RestaurantController.class, DishController.class})
@Import(SecurityConfig.class)
class ReadControllersTest {

    @Autowired
    private MockMvc mvc;

    @MockitoBean
    private RestaurantService restaurantService;

    @MockitoBean
    private DishService dishService;

    @MockitoBean
    private JwtDecoder jwtDecoder;

    private final RestaurantResponse restaurant =
            new RestaurantResponse(1L, "Testrestaurangen", "Stockholm", "Testgatan 1");
    private final DishResponse dish =
            new DishResponse(10L, 1L, "Testrestaurangen", "Pasta", new BigDecimal("129.00"));

    @Test
    void anyoneCanReadRestaurants() throws Exception {
        when(restaurantService.getAll()).thenReturn(List.of(restaurant));

        mvc.perform(get("/api/restaurants"))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        [{"id":1,"name":"Testrestaurangen","city":"Stockholm","address":"Testgatan 1"}]
                        """));
    }

    @Test
    void anyoneCanReadRestaurantById() throws Exception {
        when(restaurantService.getById(1L)).thenReturn(Optional.of(restaurant));

        mvc.perform(get("/api/restaurants/1"))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        {"id":1,"name":"Testrestaurangen","city":"Stockholm","address":"Testgatan 1"}
                        """));
    }

    @Test
    void missingRestaurantReturnsNotFound() throws Exception {
        when(restaurantService.getById(99L)).thenReturn(Optional.empty());

        mvc.perform(get("/api/restaurants/99")).andExpect(status().isNotFound());
    }

    @Test
    void emptyRestaurantsReturnEmptyJsonArray() throws Exception {
        when(restaurantService.getAll()).thenReturn(List.of());

        mvc.perform(get("/api/restaurants"))
                .andExpect(status().isOk())
                .andExpect(content().json("[]"));
    }

    @Test
    void authenticatedUserCanReadDishes() throws Exception {
        when(dishService.getAll()).thenReturn(List.of(dish));

        mvc.perform(get("/api/dishes").with(jwt()))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        [{"id":10,"restaurantId":1,"restaurantName":"Testrestaurangen","name":"Pasta","price":129.00}]
                        """));
    }

    @Test
    void authenticatedUserCanReadDishById() throws Exception {
        when(dishService.getById(10L)).thenReturn(Optional.of(dish));

        mvc.perform(get("/api/dishes/10").with(jwt()))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        {"id":10,"restaurantId":1,"restaurantName":"Testrestaurangen","name":"Pasta","price":129.00}
                        """));
    }

    @Test
    void missingDishReturnsNotFound() throws Exception {
        when(dishService.getById(99L)).thenReturn(Optional.empty());

        mvc.perform(get("/api/dishes/99").with(jwt())).andExpect(status().isNotFound());
    }

    @Test
    void emptyDishesReturnEmptyJsonArray() throws Exception {
        when(dishService.getAll()).thenReturn(List.of());

        mvc.perform(get("/api/dishes").with(jwt()))
                .andExpect(status().isOk())
                .andExpect(content().json("[]"));
    }

    @Test
    void dishesRequireAuthentication() throws Exception {
        mvc.perform(get("/api/dishes")).andExpect(status().isUnauthorized());
        mvc.perform(get("/api/dishes/10")).andExpect(status().isUnauthorized());

        verifyNoInteractions(dishService);
    }

    @Test
    void invalidRestaurantIdReturnsBadRequest() throws Exception {
        mvc.perform(get("/api/restaurants/not-a-number")).andExpect(status().isBadRequest());

        verifyNoInteractions(restaurantService);
    }

    @Test
    void invalidDishIdReturnsBadRequest() throws Exception {
        mvc.perform(get("/api/dishes/not-a-number").with(jwt())).andExpect(status().isBadRequest());

        verifyNoInteractions(dishService);
    }
}
