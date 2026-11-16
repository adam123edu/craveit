package se.edugrade.java25.restaurant.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import se.edugrade.java25.restaurant.dto.DishResponse;
import se.edugrade.java25.restaurant.mapper.DishMapper;
import se.edugrade.java25.restaurant.repository.DishRepository;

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
}
