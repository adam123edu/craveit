package se.edugrade.java25.recommendation.client;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

import java.util.List;

// Skickar en fråga till 1min.ai (OpenAI-kompatibelt API) och returnerar AI:ns svar som text
@Component
public class OneMinAiClient implements AiClient {

    private final RestClient restClient;
    private final String model;

    public OneMinAiClient(RestClient aiRestClient, @Value("${ai.model}") String model) {
        this.restClient = aiRestClient;
        this.model = model;
    }

    @Override
    public String ask(String prompt) {
        ChatRequest body = new ChatRequest(model, List.of(new Message("user", prompt)), 1000);

        ChatResponse response;
        try {
            response = restClient.post()
                    .uri("/chat/completions")
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(body)
                    .retrieve()
                    .body(ChatResponse.class);
        } catch (RestClientException e) {
            throw new AiClientException("Anropet till AI-tjänsten misslyckades", e);
        }

        if (response == null || response.choices() == null || response.choices().isEmpty()) {
            throw new AiClientException("AI-tjänsten svarade med tomt svar");
        }
        return response.choices().get(0).message().content();
    }

    // Det vi skickar. Fältnamnet i JSON är max_completion_tokens
    record ChatRequest(String model,
                       List<Message> messages,
                       @JsonProperty("max_completion_tokens") int maxCompletionTokens) {
    }

    record Message(String role, String content) {

    }
    // Det vi tar emot. Vi bryr oss bara om choices, resten ignoreras
    @JsonIgnoreProperties(ignoreUnknown = true)
    record ChatResponse(List<Choice> choices) {

    }

    @JsonIgnoreProperties(ignoreUnknown = true)
    record Choice(Message message) {
    }
}
