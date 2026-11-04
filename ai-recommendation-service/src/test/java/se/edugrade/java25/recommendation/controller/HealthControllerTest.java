package se.edugrade.java25.recommendation.controller;


import org.junit.jupiter.api.Test;
import se.edugrade.java25.recommendation.controller.HealthController;

import static org.junit.jupiter.api.Assertions.assertEquals;

class HealthControllerTest {

    @Test
    void healthReturnsUp() {

        HealthController controller = new HealthController();
        HealthController.Health response = controller.health();

        assertEquals("ai-recommendation-service", response.name());
        assertEquals("UP", response.status());
        assertEquals(200, response.code());
    }
}
