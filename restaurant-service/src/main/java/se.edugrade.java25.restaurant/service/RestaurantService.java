package se.edugrade.java25.restaurant.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import se.edugrade.java25.restaurant.dto.RestaurantResponse;
import se.edugrade.java25.restaurant.mapper.RestaurantMapper;
import se.edugrade.java25.restaurant.repository.RestaurantRepository;
import se.edugrade.java25.restaurant.dto.DishSearchResponse;
import se.edugrade.java25.restaurant.dto.RestaurantSearchResponse;
import se.edugrade.java25.restaurant.entity.Dish;
import se.edugrade.java25.restaurant.entity.Restaurant;
import se.edugrade.java25.restaurant.repository.DishRepository;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;

import java.util.List;
import java.util.Optional;

@Service
@Transactional(readOnly = true)
public class RestaurantService {

    private final RestaurantRepository restaurantRepository;
    private final RestaurantMapper restaurantMapper;
    private final DishRepository dishRepository;

    public RestaurantService(RestaurantRepository restaurantRepository, RestaurantMapper restaurantMapper,DishRepository dishRepository) {
        this.restaurantRepository = restaurantRepository;
        this.restaurantMapper = restaurantMapper;
        this.dishRepository = dishRepository;
    }

    public List<RestaurantResponse> getAll() {
        return restaurantRepository.findAll().stream()
                .map(restaurantMapper::toResponse)
                .toList();
    }

    public List<RestaurantResponse> getByCity(String city) {
        return restaurantRepository.findByCityIgnoreCase(city)
                .stream()
                .map(restaurantMapper::toResponse)
                .toList();
    }

    public Optional<RestaurantResponse> getById(Long id) {
        return restaurantRepository.findById(id).map(restaurantMapper::toResponse);
    }

    public List<RestaurantSearchResponse> searchRestaurants(
            String city,
            BigDecimal maxPrice
    ) {
        if (city == null || city.isBlank()) {
            throw new IllegalArgumentException("City is required");
        }

        if (maxPrice == null || maxPrice.signum() < 0) {
            throw new IllegalArgumentException(
                    "Maximum price must be zero or greater"
            );
        }

        String normalizedCity = city.trim();

        List<Dish> matchingDishes =
                dishRepository.findByCityAndMaxPrice(
                        normalizedCity,
                        maxPrice
                );

        Map<Long, List<DishSearchResponse>> dishesByRestaurant =
                new LinkedHashMap<>();

        Map<Long, Restaurant> restaurantsById =
                new LinkedHashMap<>();

        for (Dish dish : matchingDishes) {
            Restaurant restaurant = dish.getRestaurant();

            restaurantsById.putIfAbsent(
                    restaurant.getId(),
                    restaurant
            );

            dishesByRestaurant
                    .computeIfAbsent(
                            restaurant.getId(),
                            id -> new ArrayList<>()
                    )
                    .add(new DishSearchResponse(
                            dish.getId(),
                            dish.getName(),
                            dish.getDescription(),
                            dish.getPrice(),
                            dish.getImageUrl()
                    ));
        }

        return restaurantsById.values()
                .stream()
                .map(restaurant -> new RestaurantSearchResponse(
                        restaurant.getId(),
                        restaurant.getName(),
                        restaurant.getCity(),
                        restaurant.getAddress(),
                        restaurant.getCategory(),
                        restaurant.getWebsite(),
                        restaurant.getRating(),
                        dishesByRestaurant.get(restaurant.getId()),
                        restaurant.getImageUrl()
                ))
                .toList();
    }
}
