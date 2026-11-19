package se.edugrade.java25.restaurant.repository;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.springframework.boot.testcontainers.service.connection.ServiceConnection;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;
import org.testcontainers.mysql.MySQLContainer;
import org.springframework.boot.jpa.test.autoconfigure.TestEntityManager;
import se.edugrade.java25.restaurant.entity.Dish;
import se.edugrade.java25.restaurant.entity.Restaurant;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import static org.junit.jupiter.api.Assertions.assertTrue;
import java.util.Set;
import java.util.stream.Collectors;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;

import static org.junit.jupiter.api.Assertions.assertNotNull;

@Testcontainers
@DataJpaTest
class DishRepositoryIntegrationTest {

    @Container
    @ServiceConnection
    static MySQLContainer mysql = new MySQLContainer("mysql:8.4");

    @Autowired
    private DishRepository dishRepository;

    @Test
    void repositoryIsAvailable() {
        assertNotNull(dishRepository);
    }

    @Autowired
    private TestEntityManager entityManager;

    @Test
    void searchByFiltersReturnsDishesWithinPriceRange() {

        // Arrange: create a test restaurant
        Restaurant restaurant = new Restaurant(
                "Test Restaurant",
                "Stockholm",
                "Test Street 1",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        // Arrange: create dishes in three price categories
        Dish cheapDish = new Dish(
                "Cheap Pasta",
                "Budget meal",
                new BigDecimal("89.00"),
                restaurant
        );

        Dish mediumDish = new Dish(
                "Medium Pasta",
                "Regular meal",
                new BigDecimal("150.00"),
                restaurant
        );

        Dish expensiveDish = new Dish(
                "Expensive Pasta",
                "Premium meal",
                new BigDecimal("250.00"),
                restaurant
        );

        entityManager.persist(cheapDish);
        entityManager.persist(mediumDish);
        entityManager.persist(expensiveDish);

        entityManager.flush();
        entityManager.clear();

        // Act: search for dishes between 100.01 and 200 SEK
        List<Dish> results = dishRepository.searchByFilters(
                null,
                new BigDecimal("100.01"),
                new BigDecimal("200.00")
        );

        // Assert: only the medium-priced dish should match
        assertEquals(1, results.size());
        assertEquals("Medium Pasta", results.getFirst().getName());
        assertEquals(
                0,
                new BigDecimal("150.00")
                        .compareTo(results.getFirst().getPrice())
        );
    }

    @ParameterizedTest
    @CsvSource({
            "0, 100, Cheap Pasta",
            "100.01, 200, Medium Pasta",
            "200.01, 1000, Expensive Pasta"
    })
    void searchByFiltersReturnsCorrectPriceCategory(
            String minPrice,
            String maxPrice,
            String expectedDish
    ) {
        Restaurant restaurant = new Restaurant(
                "Price Test Restaurant",
                "Stockholm",
                "Test Street 2",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Cheap Pasta", "Budget meal",
                new BigDecimal("89.00"), restaurant
        ));

        entityManager.persist(new Dish(
                "Medium Pasta", "Regular meal",
                new BigDecimal("150.00"), restaurant
        ));

        entityManager.persist(new Dish(
                "Expensive Pasta", "Premium meal",
                new BigDecimal("250.00"), restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        List<Dish> results = dishRepository.searchByFilters(
                null,
                new BigDecimal(minPrice),
                new BigDecimal(maxPrice)
        );

        assertEquals(1, results.size());
        assertEquals(expectedDish, results.getFirst().getName());
    }

    @Test
    void searchByFiltersWithoutBudgetReturnsAllDishes() {

        Restaurant restaurant = new Restaurant(
                "No Budget Restaurant",
                "Stockholm",
                "Test Street 3",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Cheap Pasta",
                "Budget meal",
                new BigDecimal("89.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Medium Pasta",
                "Regular meal",
                new BigDecimal("150.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Expensive Pasta",
                "Premium meal",
                new BigDecimal("250.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        // No search term and no price restrictions
        List<Dish> results = dishRepository.searchByFilters(
                null,
                null,
                null
        );

        assertEquals(3, results.size());
    }

    @Test
    void searchByFiltersReturnsEmptyListWhenNoDishesMatchBudget() {

        // Arrange
        Restaurant restaurant = new Restaurant(
                "Budget Test Restaurant",
                "Stockholm",
                "Test Street 4",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Cheap Pasta",
                "Budget meal",
                new BigDecimal("89.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Expensive Pasta",
                "Premium meal",
                new BigDecimal("250.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        // Act: maximum budget is 50 SEK
        List<Dish> results = dishRepository.searchByFilters(
                null,
                null,
                new BigDecimal("50.00")
        );

        // Assert: no dishes should match
        assertTrue(results.isEmpty());
    }

    @Test
    void searchByFiltersCombinesDishNameAndPrice() {

        // Arrange
        Restaurant restaurant = new Restaurant(
                "Pizza Test Restaurant",
                "Stockholm",
                "Test Street 5",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Margherita Pizza",
                "Classic pizza",
                new BigDecimal("99.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Pepperoni Pizza",
                "Spicy pizza",
                new BigDecimal("189.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Pasta Carbonara",
                "Creamy pasta",
                new BigDecimal("120.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        // Act: search for pizza with a maximum price of 150 SEK
        List<Dish> results = dishRepository.searchByFilters(
                "pizza",
                null,
                new BigDecimal("150.00")
        );

        // Assert
        assertEquals(1, results.size());
        assertEquals("Margherita Pizza", results.getFirst().getName());
    }

    @Test
    void searchByFiltersIncludesExactPriceBoundaries() {

        Restaurant restaurant = new Restaurant(
                "Boundary Test Restaurant",
                "Stockholm",
                "Test Street 6",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Budget Pizza",
                "Pizza at exact budget limit",
                new BigDecimal("100.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Regular Pizza",
                "Pizza at exact upper limit",
                new BigDecimal("200.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        // Exact maximum price
        List<Dish> budgetResults = dishRepository.searchByFilters(
                null,
                null,
                new BigDecimal("100.00")
        );

        assertEquals(1, budgetResults.size());
        assertEquals("Budget Pizza", budgetResults.getFirst().getName());

        // Exact minimum price
        List<Dish> regularResults = dishRepository.searchByFilters(
                null,
                new BigDecimal("200.00"),
                null
        );

        assertEquals(1, regularResults.size());
        assertEquals("Regular Pizza", regularResults.getFirst().getName());
    }

    @Test
    void searchByFiltersIgnoresCase() {

        Restaurant restaurant = new Restaurant(
                "Case Test Restaurant",
                "Stockholm",
                "Test Street 7",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Margherita Pizza",
                "Classic pizza",
                new BigDecimal("120.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        List<Dish> lowercase = dishRepository.searchByFilters(
                "pizza", null, null
        );

        List<Dish> uppercase = dishRepository.searchByFilters(
                "PIZZA", null, null
        );

        assertEquals(1, lowercase.size());
        assertEquals(1, uppercase.size());
        assertEquals(lowercase.getFirst().getId(), uppercase.getFirst().getId());
    }


    @Test
    void searchByFiltersWithOnlyMinimumPrice() {

        Restaurant restaurant = new Restaurant(
                "Minimum Price Restaurant",
                "Stockholm",
                "Test Street 8",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Cheap Pasta",
                "Budget meal",
                new BigDecimal("89.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Expensive Pasta",
                "Premium meal",
                new BigDecimal("250.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        List<Dish> results = dishRepository.searchByFilters(
                null,
                new BigDecimal("200.01"),
                null
        );

        assertEquals(1, results.size());
        assertEquals("Expensive Pasta", results.getFirst().getName());
    }


    @Test
    void searchByFiltersHandlesDecimalPrecision() {

        Restaurant restaurant = new Restaurant(
                "Decimal Test Restaurant",
                "Stockholm",
                "Test Street 9",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Exact Budget",
                "Price exactly 100",
                new BigDecimal("100.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Just Above Budget",
                "Price just above 100",
                new BigDecimal("100.01"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Higher Price",
                "Price 100.99",
                new BigDecimal("100.99"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        List<Dish> results = dishRepository.searchByFilters(
                null,
                null,
                new BigDecimal("100.00")
        );

        assertEquals(1, results.size());
        assertEquals("Exact Budget", results.getFirst().getName());
    }


    //Combined restaurant search - city and max price
    @Test
    void findByCityAndMaxPriceFiltersCorrectly() {
        // Arrange: restaurants in two different cities
        Restaurant stockholm = new Restaurant(
                "Stockholm Restaurant",
                "Stockholm",
                "Test Street 10",
                "Italian",
                "https://example.com"
        );

        Restaurant uppsala = new Restaurant(
                "Uppsala Restaurant",
                "Uppsala",
                "Test Street 11",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(stockholm);
        entityManager.persist(uppsala);

        entityManager.persist(new Dish(
                "Stockholm Cheap",
                "Budget meal",
                new BigDecimal("100.00"),
                stockholm
        ));

        entityManager.persist(new Dish(
                "Stockholm Medium",
                "Regular meal",
                new BigDecimal("200.00"),
                stockholm
        ));

        entityManager.persist(new Dish(
                "Stockholm Expensive",
                "Premium meal",
                new BigDecimal("300.00"),
                stockholm
        ));

        entityManager.persist(new Dish(
                "Uppsala Cheap",
                "Budget meal",
                new BigDecimal("90.00"),
                uppsala
        ));

        entityManager.flush();
        entityManager.clear();

        // Act
        List<Dish> results = dishRepository.findByCityAndMaxPrice(
                "Stockholm",
                new BigDecimal("250.00")
        );

        // Assert: only two Stockholm dishes within budget
        assertEquals(2, results.size());

        Set<String> names = results.stream()
                .map(Dish::getName)
                .collect(Collectors.toSet());

        assertEquals(
                Set.of("Stockholm Cheap", "Stockholm Medium"),
                names
        );

        assertTrue(results.stream().allMatch(
                dish -> dish.getRestaurant()
                        .getCity()
                        .equals("Stockholm")
        ));

        assertTrue(results.stream().allMatch(
                dish -> dish.getPrice()
                        .compareTo(new BigDecimal("250.00")) <= 0
        ));
    }

    @Test
    void findByCityAndMaxPriceIsCaseInsensitive() {
        Restaurant restaurant = new Restaurant(
                "Case Restaurant",
                "Stockholm",
                "Test Street 12",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Test Pasta",
                "Pasta dish",
                new BigDecimal("120.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        List<Dish> lowercase = dishRepository.findByCityAndMaxPrice(
                "stockholm",
                new BigDecimal("200.00")
        );

        List<Dish> uppercase = dishRepository.findByCityAndMaxPrice(
                "STOCKHOLM",
                new BigDecimal("200.00")
        );

        assertEquals(1, lowercase.size());
        assertEquals(1, uppercase.size());

        assertEquals(
                lowercase.getFirst().getId(),
                uppercase.getFirst().getId()
        );
    }

    @Test
    void findByCityAndMaxPriceIncludesExactPrice() {
        Restaurant restaurant = new Restaurant(
                "Exact Price Restaurant",
                "Stockholm",
                "Test Street 13",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Exact Price Dish",
                "Exactly at budget limit",
                new BigDecimal("250.00"),
                restaurant
        ));

        entityManager.persist(new Dish(
                "Above Limit Dish",
                "Just above budget",
                new BigDecimal("250.01"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        List<Dish> results = dishRepository.findByCityAndMaxPrice(
                "Stockholm",
                new BigDecimal("250.00")
        );

        assertEquals(1, results.size());
        assertEquals(
                "Exact Price Dish",
                results.getFirst().getName()
        );
    }

    @Test
    void findByCityAndMaxPriceReturnsEmptyWhenNoMatches() {
        Restaurant restaurant = new Restaurant(
                "Expensive Restaurant",
                "Stockholm",
                "Test Street 14",
                "Italian",
                "https://example.com"
        );

        entityManager.persist(restaurant);

        entityManager.persist(new Dish(
                "Expensive Dish",
                "Premium meal",
                new BigDecimal("500.00"),
                restaurant
        ));

        entityManager.flush();
        entityManager.clear();

        List<Dish> results = dishRepository.findByCityAndMaxPrice(
                "Stockholm",
                new BigDecimal("100.00")
        );

        assertTrue(results.isEmpty());
    }
}