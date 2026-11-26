package se.edugrade.java25.restaurant.dto;

import java.math.BigDecimal;

// Det klienten får tillbaka för en maträtt, aldrig själva entiteten. Restaurangen skickas med som id och namn
public record DishResponse(
        Long id,
        Long restaurantId,
        String restaurantName,
        String name,
        String description,
        BigDecimal price,
        String imageUrl
) {
}