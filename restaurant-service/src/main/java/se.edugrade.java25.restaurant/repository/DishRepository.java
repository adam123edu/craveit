package se.edugrade.java25.restaurant.repository;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import se.edugrade.java25.restaurant.entity.Dish;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.math.BigDecimal;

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

    @EntityGraph(attributePaths = "restaurant")
    @Query("""
        SELECT d FROM Dish d
        WHERE (:dishName IS NULL
               OR LOWER(d.name) LIKE LOWER(CONCAT('%', :dishName, '%')))
          AND (:minPrice IS NULL OR d.price >= :minPrice)
          AND (:maxPrice IS NULL OR d.price <= :maxPrice)
        """)
    List<Dish> searchByFilters(
            @Param("dishName") String dishName,
            @Param("minPrice") BigDecimal minPrice,
            @Param("maxPrice") BigDecimal maxPrice
    );

    @EntityGraph(attributePaths = "restaurant")
    @Query("""
    SELECT d FROM Dish d
    WHERE LOWER(d.restaurant.city) = LOWER(:city)
      AND d.price <= :maxPrice
    """)
    List<Dish> findByCityAndMaxPrice(
            @Param("city") String city,
            @Param("maxPrice") BigDecimal maxPrice
    );
}
