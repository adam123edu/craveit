package se.edugrade.java25.restaurant.repository;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import se.edugrade.java25.restaurant.entity.Dish;

import java.util.List;
import java.util.Optional;

public interface DishRepository extends JpaRepository<Dish, Long> {

    // Hämta restaurangen samtidigt eftersom DishResponse innehåller dess id och namn.
    @Override
    @EntityGraph(attributePaths = "restaurant")
    List<Dish> findAll();

    @Override
    @EntityGraph(attributePaths = "restaurant")
    Optional<Dish> findById(Long id);

    @EntityGraph(attributePaths = "restaurant")
    List<Dish> findDishByNameContainingIgnoreCase(String dishName);
}
