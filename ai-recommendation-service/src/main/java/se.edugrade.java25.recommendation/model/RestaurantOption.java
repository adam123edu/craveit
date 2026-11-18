package se.edugrade.java25.recommendation.model;

// En resturang som Ai:n kan välja bland. Menu kan vara tom
public record RestaurantOption(Long id, String name, String city, String category, String menu) {
}
