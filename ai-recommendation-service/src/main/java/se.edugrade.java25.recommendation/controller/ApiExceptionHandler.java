package se.edugrade.java25.recommendation.controller;

import org.slf4j.LoggerFactory;
import org.slf4j.Logger;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import se.edugrade.java25.recommendation.client.AiClientException;
import se.edugrade.java25.recommendation.client.RestaurantServiceException;


@RestControllerAdvice
public class ApiExceptionHandler {

    private static final Logger log = LoggerFactory.getLogger(ApiExceptionHandler.class);

    public record ErrorResponse(String message) {

    }

    @ExceptionHandler(AiClientException.class)
    public ResponseEntity<ErrorResponse> handleAiFailure(AiClientException e) {
        log.warn("AI-anrop misslyckades: {}", e.getMessage(), e);
        return ResponseEntity.status(HttpStatus.BAD_GATEWAY)
                .body(new ErrorResponse("AI-tjänsten kunde inte svara just nu"));
    }

    @ExceptionHandler(RestaurantServiceException.class)
    public ResponseEntity<ErrorResponse> handleRestaurantServiceFailure(RestaurantServiceException e) {
        log.warn("Anropet till restaurant-service misslyckades: {}", e.getMessage(), e);
        return ResponseEntity.status(HttpStatus.BAD_GATEWAY)
                .body(new ErrorResponse("Kunde inte hämta restauranger just nu"));
    }
}
