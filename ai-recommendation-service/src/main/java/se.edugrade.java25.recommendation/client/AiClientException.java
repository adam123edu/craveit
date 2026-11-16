package se.edugrade.java25.recommendation.client;

// Det här kastas när anropet till AI tjänsten misslyckas eller svaret blir tomt
public class AiClientException extends RuntimeException {

    public AiClientException(String message) {
        super(message);
    }

    public AiClientException(String message, Throwable cause) {
        super(message, cause);
    }
}
