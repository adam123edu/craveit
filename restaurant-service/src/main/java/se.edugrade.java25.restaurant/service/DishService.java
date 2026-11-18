package se.edugrade.java25.restaurant.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.mapper.DishMapper;
import se.edugrade.java25.restaurant.repository.DishRepository;
import java.math.BigDecimal;

import java.util.List;
import java.util.Optional;

@Service
@Transactional(readOnly = true)
public class DishService {

    private final DishRepository dishRepository;
    private final DishMapper dishMapper;

    public DishService(DishRepository dishRepository, DishMapper dishMapper) {
        this.dishRepository = dishRepository;
        this.dishMapper = dishMapper;
    }

    public List<DishResponse> getAll() {
        return dishRepository.findAll().stream()
                .map(dishMapper::toResponse)
                .toList();
    }

    public Optional<DishResponse> getById(Long id) {
        return dishRepository.findById(id).map(dishMapper::toResponse);
    }

    public List<DishResponse> searchDish(String dishName) {
        return dishRepository.findDishByNameContainingIgnoreCase(dishName)
                .stream()
                .map(dishMapper::toResponse)
                .toList();
    }

    public List<DishResponse> searchByFilters(
            String dishName,
            BigDecimal minPrice,
            BigDecimal maxPrice
    ) {
        // Validate price range
        if (minPrice != null && minPrice.signum() < 0) {
            throw new IllegalArgumentException("Minimum price cannot be negative");
        }

        if (maxPrice != null && maxPrice.signum() < 0) {
            throw new IllegalArgumentException("Maximum price cannot be negative");
        }

        if (minPrice != null && maxPrice != null
                && minPrice.compareTo(maxPrice) > 0) {
            throw new IllegalArgumentException(
                    "Minimum price cannot be greater than maximum price"
            );
        }

        // Normalize search term
        String normalizedName = (dishName == null || dishName.isBlank())
                ? null
                : dishName.trim();

        return dishRepository.searchByFilters(
                        normalizedName,
                        minPrice,
                        maxPrice
                )
                .stream()
                .map(dishMapper::toResponse)
                .toList();
    }
}
