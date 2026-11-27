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
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user;
import se.edugrade.java25.restaurant.dto.DishSearchResponse;
import se.edugrade.java25.restaurant.dto.RestaurantSearchResponse;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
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
            new RestaurantResponse(1L, "Testrestaurangen", "Stockholm", "Testgatan 1","Italienskt",
                    "https://example.com", new BigDecimal("4.5"), null);
    private final DishResponse dish =
            new DishResponse(10L, 1L, "Testrestaurangen", "Pasta", "Pasta med tomatsås", new BigDecimal("129.00"), null);

    @Test
    void anyoneCanReadRestaurants() throws Exception {
        when(restaurantService.getAll()).thenReturn(List.of(restaurant));

        mvc.perform(get("/api/restaurants"))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        [{"id":1,"name":"Testrestaurangen","city":"Stockholm","address":"Testgatan 1","category":"Italienskt","website":"https://example.com"}]
                        """));
    }

    @Test
    void anyoneCanReadRestaurantById() throws Exception {
        when(restaurantService.getById(1L)).thenReturn(Optional.of(restaurant));

        mvc.perform(get("/api/restaurants/1"))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        {"id":1,"name":"Testrestaurangen","city":"Stockholm","address":"Testgatan 1","category":"Italienskt","website":"https://example.com"}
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
    void anyoneCanReadDishes() throws Exception {
        when(dishService.getAll()).thenReturn(List.of(dish));

        mvc.perform(get("/api/dishes"))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        [{"id":10,"restaurantId":1,"restaurantName":"Testrestaurangen","name":"Pasta","description":"Pasta med tomatsås","price":129.00}]
                        """));
    }

    @Test
    void anyoneCanReadDishById() throws Exception {
        when(dishService.getById(10L)).thenReturn(Optional.of(dish));

        mvc.perform(get("/api/dishes/10"))
                .andExpect(status().isOk())
                .andExpect(content().json("""
                        {"id":10,"restaurantId":1,"restaurantName":"Testrestaurangen","name":"Pasta","description":"Pasta med tomatsås","price":129.00}
                        """));
    }

    @Test
    void missingDishReturnsNotFound() throws Exception {
        when(dishService.getById(99L)).thenReturn(Optional.empty());

        mvc.perform(get("/api/dishes/99")).andExpect(status().isNotFound());
    }

    @Test
    void emptyDishesReturnEmptyJsonArray() throws Exception {
        when(dishService.getAll()).thenReturn(List.of());

        mvc.perform(get("/api/dishes"))
                .andExpect(status().isOk())
                .andExpect(content().json("[]"));
    }

    @Test
    void creatingDishesRequiresAuthentication() throws Exception {
        mvc.perform(post("/api/dishes")).andExpect(status().isUnauthorized());

        verifyNoInteractions(dishService);
    }

    @Test
    void invalidRestaurantIdReturnsBadRequest() throws Exception {
        mvc.perform(get("/api/restaurants/not-a-number")).andExpect(status().isBadRequest());

        verifyNoInteractions(restaurantService);
    }

    @Test
    void invalidDishIdReturnsBadRequest() throws Exception {
        mvc.perform(get("/api/dishes/not-a-number")).andExpect(status().isBadRequest());

        verifyNoInteractions(dishService);
    }

    @Test
    void anyoneCanFilterRestaurantsByStockholm() throws Exception {
        when(restaurantService.getByCity("Stockholm"))
                .thenReturn(List.of(restaurant));

        mvc.perform(get("/api/restaurants")
                        .param("city", "Stockholm"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].name").value("Testrestaurangen"))
                .andExpect(jsonPath("$[0].city").value("Stockholm"))
                .andExpect(jsonPath("$.length()").value(1));

        verify(restaurantService).getByCity("Stockholm");
        verify(restaurantService, never()).getAll();
    }

    @Test
    void anyoneCanFilterRestaurantsByUppsala() throws Exception {
        RestaurantResponse uppsalaRestaurant =
                new RestaurantResponse(
                        2L,
                        "Uppsala Restaurang",
                        "Uppsala",
                        "Testgatan 2",
                        "Svenskt",
                        "https://example.com",
                        new BigDecimal("4.5"),
                        null
                );

        when(restaurantService.getByCity("Uppsala"))
                .thenReturn(List.of(uppsalaRestaurant));

        mvc.perform(get("/api/restaurants")
                        .param("city", "Uppsala"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].name").value("Uppsala Restaurang"))
                .andExpect(jsonPath("$[0].city").value("Uppsala"))
                .andExpect(jsonPath("$[0].rating").value(4.5))
                .andExpect(jsonPath("$.length()").value(1));

        verify(restaurantService).getByCity("Uppsala");
        verify(restaurantService, never()).getAll();
    }

    @Test
    void unknownCityReturnsEmptyJsonArray() throws Exception {
        when(restaurantService.getByCity("Göteborg"))
                .thenReturn(List.of());

        mvc.perform(get("/api/restaurants")
                        .param("city", "Göteborg"))
                .andExpect(status().isOk())
                .andExpect(content().json("[]"));

        verify(restaurantService).getByCity("Göteborg");
    }

    @Test
    void searchDishesByPriceRangeReturnsMatchingDishes() throws Exception {
        when(dishService.searchByFilters(
                null,
                new BigDecimal("100.01"),
                new BigDecimal("200.00")
        )).thenReturn(List.of(dish));

        mvc.perform(get("/api/dishes/search")
                        .param("minPrice", "100.01")
                        .param("maxPrice", "200.00")
                        .with(user("testuser")))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(1))
                .andExpect(jsonPath("$[0].name").value("Pasta"))
                .andExpect(jsonPath("$[0].price").value(129.00));

        verify(dishService).searchByFilters(
                null,
                new BigDecimal("100.01"),
                new BigDecimal("200.00")
        );
    }

    @Test
    void searchDishesWithInvalidPriceRangeReturnsBadRequest() throws Exception {

        when(dishService.searchByFilters(
                null,
                new BigDecimal("300.00"),
                new BigDecimal("100.00")
        )).thenThrow(new IllegalArgumentException(
                "Minimum price cannot be greater than maximum price"
        ));

        mvc.perform(get("/api/dishes/search")
                        .param("minPrice", "300.00")
                        .param("maxPrice", "100.00")
                        .with(user("testuser")))
                .andExpect(status().isBadRequest())
                .andExpect(content().string(
                        "Minimum price cannot be greater than maximum price"
                ));
    }


    // Combined restaurant search endpoint
    @Test
    void searchRestaurantsReturns200WithResults() throws Exception {
        RestaurantSearchResponse response = new RestaurantSearchResponse(
                1L,
                "Bella Italia",
                "Stockholm",
                "Testgatan 1",
                "Italian",
                "https://example.com",
                new BigDecimal("4.7"),
                List.of(
                        new DishSearchResponse(
                                10L,
                                "Pasta",
                                "Fresh pasta",
                                new BigDecimal("150.00"),
                                null
                        ),
                        new DishSearchResponse(
                                11L,
                                "Pizza",
                                "Margherita pizza",
                                new BigDecimal("200.00"),
                                null
                        )
                ),
                "https://example.com/restaurant.jpg"
        );

        when(restaurantService.searchRestaurants(
                "Stockholm",
                new BigDecimal("250.00")
        )).thenReturn(List.of(response));

        mvc.perform(get("/api/restaurants/search")
                        .param("city", "Stockholm")
                        .param("maxPrice", "250.00"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(1))
                .andExpect(jsonPath("$[0].imageUrl").value("https://example.com/restaurant.jpg"))
                .andExpect(jsonPath("$[0].id").value(1))
                .andExpect(jsonPath("$[0].name").value("Bella Italia"))
                .andExpect(jsonPath("$[0].city").value("Stockholm"))
                .andExpect(jsonPath("$[0].rating").value(4.7))
                .andExpect(jsonPath("$[0].dishes.length()").value(2))
                .andExpect(jsonPath("$[0].dishes[0].name").value("Pasta"))
                .andExpect(jsonPath("$[0].dishes[0].price").value(150.00))
                .andExpect(jsonPath("$[0].dishes[1].name").value("Pizza"))
                .andExpect(jsonPath("$[0].dishes[1].price").value(200.00));

        verify(restaurantService).searchRestaurants(
                "Stockholm",
                new BigDecimal("250.00")
        );
    }

    @Test
    void searchRestaurantsReturnsEmptyArrayWhenNoMatches() throws Exception {
        when(restaurantService.searchRestaurants(
                "Stockholm",
                new BigDecimal("50.00")
        )).thenReturn(List.of());

        mvc.perform(get("/api/restaurants/search")
                        .param("city", "Stockholm")
                        .param("maxPrice", "50.00"))
                .andExpect(status().isOk())
                .andExpect(content().json("[]"));

        verify(restaurantService).searchRestaurants(
                "Stockholm",
                new BigDecimal("50.00")
        );
    }

    @Test
    void searchRestaurantsReturns400ForNegativePrice() throws Exception {
        when(restaurantService.searchRestaurants(
                "Stockholm",
                new BigDecimal("-50.00")
        )).thenThrow(new IllegalArgumentException(
                "Maximum price must be zero or greater"
        ));

        mvc.perform(get("/api/restaurants/search")
                        .param("city", "Stockholm")
                        .param("maxPrice", "-50.00"))
                .andExpect(status().isBadRequest())
                .andExpect(content().string(
                        "Maximum price must be zero or greater"
                ));
    }

    @Test
    void searchRestaurantsReturns400ForEmptyCity() throws Exception {
        when(restaurantService.searchRestaurants(
                "",
                new BigDecimal("250.00")
        )).thenThrow(new IllegalArgumentException(
                "City is required"
        ));

        mvc.perform(get("/api/restaurants/search")
                        .param("city", "")
                        .param("maxPrice", "250.00"))
                .andExpect(status().isBadRequest())
                .andExpect(content().string("City is required"));
    }

    @Test
    void searchRestaurantsReturns400ForMissingParameters() throws Exception {
        // Missing maxPrice
        mvc.perform(get("/api/restaurants/search")
                        .param("city", "Stockholm"))
                .andExpect(status().isBadRequest());

        // Missing city
        mvc.perform(get("/api/restaurants/search")
                        .param("maxPrice", "250.00"))
                .andExpect(status().isBadRequest());

        verifyNoInteractions(restaurantService);
    }

    @Test
    void searchRestaurantsReturns400ForInvalidPriceFormat() throws Exception {
        mvc.perform(get("/api/restaurants/search")
                        .param("city", "Stockholm")
                        .param("maxPrice", "not-a-number"))
                .andExpect(status().isBadRequest());

        verifyNoInteractions(restaurantService);
    }
}
