package se.edugrade.java25.restaurant.dto;

import java.math.BigDecimal;

// Det klienten får tillbaka för en restaurang, aldrig själva entiteten
public record RestaurantResponse(
        Long id,
        String name,
        String city,
        String address,
        String category,
        String website,
        BigDecimal rating,
        String imageUrl
) {
}