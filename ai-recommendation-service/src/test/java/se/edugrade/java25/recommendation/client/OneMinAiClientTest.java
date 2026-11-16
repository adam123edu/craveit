package se.edugrade.java25.recommendation.client;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.method;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.requestTo;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withServerError;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withSuccess;


class OneMinAiClientTest {

    @Test
    void askReturnsTheAnswerFromTheAi() {
        RestClient.Builder builder = RestClient.builder().baseUrl("http://localhost");
        MockRestServiceServer server = MockRestServiceServer.bindTo(builder).build();
        OneMinAiClient client = new OneMinAiClient(builder.build(), "test-model");

        server.expect(requestTo("http://localhost/chat/completions"))
                .andExpect(method(HttpMethod.POST))
                .andRespond(withSuccess(
                        "{\"choices\":[{\"message\":{\"role\":\"assistant\",\"content\":\"Hej!\"}}]}",
                        MediaType.APPLICATION_JSON));

        assertEquals("Hej!", client.ask("Säg hej"));
        server.verify();
    }

    @Test
    void askThrowsAiClientExceptionWhenTheAiFails() {
        RestClient.Builder builder = RestClient.builder().baseUrl("http://localhost");
        MockRestServiceServer server = MockRestServiceServer.bindTo(builder).build();
        OneMinAiClient client = new OneMinAiClient(builder.build(), "test-model");

        server.expect(requestTo("http://localhost/chat/completions"))
                .andRespond(withServerError());

        assertThrows(AiClientException.class, () -> client.ask("Säg hej"));
    }
}
