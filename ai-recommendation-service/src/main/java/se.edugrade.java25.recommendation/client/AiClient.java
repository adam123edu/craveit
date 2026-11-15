package se.edugrade.java25.recommendation.client;


// Allt som pratar med en Ai går via det här interfacet
// Byter vi sedan leverantör så byter vi bara klassen som implementerar det
public interface AiClient {

    String ask(String prompt);
}
