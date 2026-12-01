# CraveIT – AI Recommendation Service

## Overview

The AI Recommendation Service is a backend microservice of CraveIT responsible for selecting restaurants that match a user's preferences.

It receives the user's city, budget, allergies and a free-text wish, fetches candidate restaurants from the Restaurant Service, and asks a large language model to pick the ones that fit. The service validates every suggestion against its own data before returning it.

The service is part of the CraveIT monorepository.

## Features

- Accept user preferences: free text, city, maximum price, allergens and dietary choices.
- Fetch candidate restaurants from the Restaurant Service.
- Limit the amount of data sent to the AI provider to control cost.
- Let the AI select restaurants and the dishes that match the request.
- Validate every restaurant and dish ID against the data that was sent.
- Sort results by rating in our own code, not by the AI.
- Fall back to a rating-sorted list when the AI provider is unavailable.
- JWT authentication through Keycloak.
- Health check endpoint.

## Tech Stack

- Java 25
- Spring Boot 4.0.6
- Spring Web MVC
- Spring Security / OAuth2 Resource Server
- Spring RestClient
- Jackson 3
- Keycloak
- 1min.ai (OpenAI-compatible API)
- Maven
- Docker
- JUnit Jupiter / Mockito

## Project Structure

```text
ai-recommendation-service/
├── src/
│   ├── main/
│   │   ├── java/se.edugrade.java25.recommendation/
│   │   │   ├── client/
│   │   │   ├── config/
│   │   │   ├── controller/
│   │   │   ├── dto/
│   │   │   └── service/
│   │   └── resources/
│   └── test/
├── Dockerfile
├── pom.xml
└── README.md
```

The service has no database of its own. All restaurant data comes from the Restaurant Service.

## How the Recommendation Works

1. **Fetch candidates.** The service calls the Restaurant Service search endpoint with the city and maximum price. At the highest budget, a search in Stockholm can return close to 50 restaurants and over 1,600 dishes.
2. **Return early if empty.** If no restaurants match, an empty result is returned and the AI provider is never called.
3. **Limit the prompt.** Only the 20 highest-rated restaurants are sent, with at most 10 dishes each, picked at even intervals from cheapest to most expensive so the AI sees small dishes, main courses and desserts. Cost grows with prompt size, and the provider has an upper limit, so sending everything is not an option.
4. **Build the prompt.** The prompt contains the restaurant and dish list with IDs, the user's wish, allergens and dietary choices, and a set of rules: use only items from the list, pick at most five, do not rank them.
5. **Ask the AI.** If the answer is not valid JSON, one retry is made. After two failed attempts the service falls back.
6. **Validate the answer.** Every restaurant ID in the response is looked up in the list that was sent. Anything the AI invented is discarded. The same applies to dish IDs: a dish that does not belong to that restaurant is filtered out.
7. **Sort in Java.** The selected restaurants are sorted by rating, descending, with name as a tiebreaker and restaurants without a rating last. The AI decides which restaurants are shown, our code decides the order.

The reason the AI does not rank is that it does not answer the same way every time. Sorting in code means the same selection always produces the same order.

## REST API

Base URL: `http://localhost:8081`

| Method | Endpoint | Description | Auth |
|---|---|---|---|
| `GET` | `/health` | Service status | Public |
| `POST` | `/api/recommendations` | Get AI-selected restaurants | JWT |

### Request

```json
{
  "query": "something quick and filling",
  "city": "Stockholm",
  "maxPrice": 200,
  "allergens": ["gluten", "vegetariskt"]
}
```

| Field | Required | Rules |
|---|---|---|
| `query` | Yes | Not blank, max 300 characters |
| `city` | Yes | Not blank |
| `maxPrice` | Yes | Greater than zero |
| `allergens` | No | List of strings |

The prompt separates allergens from dietary choices. `"vegetariskt"` is a dietary choice, meaning something the user wants, not something the AI should avoid.

### Response

```json
{
  "recommendations": [
    {
      "rank": 1,
      "restaurantId": 43,
      "restaurantName": "Riche",
      "city": "Stockholm",
      "address": "Birger Jarlsgatan 4",
      "category": "Franskt",
      "website": "https://riche.se",
      "rating": 4.6,
      "imageUrl": "https://images.unsplash.com/...",
      "dishes": [
        {
          "id": 1604,
          "name": "Toast Skagen",
          "description": "Med löjrom",
          "price": 185.00,
          "imageUrl": "https://images.unsplash.com/..."
        }
      ],
      "reason": "Short motivation in Swedish"
    }
  ],
  "message": null
}
```

`message` is `null` when the AI selection worked. When it is set, the list comes from the fallback and the message explains why.

### HTTP Status Codes

| Status | Description |
|---|---|
| `200 OK` | Successful request, including fallback results |
| `400 Bad Request` | Validation failed on the request body |
| `401 Unauthorized` | Missing or invalid JWT |
| `502 Bad Gateway` | The Restaurant Service could not be reached |

A failing AI provider does not produce an error status. The user still gets restaurants, sorted by rating, together with a message.

### Error Handling

| Situation | Behaviour |
|---|---|
| Restaurant Service unavailable | `502`, nothing to show without restaurants |
| AI provider unavailable | Fallback list sorted by rating, with a message |
| AI answers in the wrong format | One retry, then fallback |
| AI returns an empty list | Empty result, this is a valid answer |
| AI picks a restaurant but no dishes | All dishes sent for that restaurant are returned, at most 10 |
| AI picks only dishes that do not exist | Same as above, so a card is never shown without dishes |
| AI invents restaurants or dishes | Those entries are discarded |

The prompt asks the AI to pick at most five restaurants, but the code does not enforce it. The frontend shows three.

## Authentication and Security

The service is an OAuth2 Resource Server. It validates JWT tokens issued by Keycloak but does not log anyone in itself.

`/health` is public so the frontend can show whether the service is alive. Everything else requires a valid token. Sessions are stateless and CSRF is disabled, since the token is sent in a header on every request.

CORS allows `GET` and `POST` from the configured frontend origin, with the `Authorization` and `Content-Type` headers.

The service calls the Restaurant Service without a token, because the search endpoint is public.

## Getting Started

### Prerequisites

- Java 25
- Maven
- Docker and Docker Compose
- A running Restaurant Service with imported data
- An API key from [app.1min.ai](https://app.1min.ai)

### 1. Configure Environment Variables

Create a `.env` file in `ai-recommendation-service/`, or set the variables in the environment. The path matters: `spring.config.import` reads `.env` relative to the directory the service is started from.

| Variable | Description | Default |
|---|---|---|
| `ONEMIN_API_KEY` | API key for 1min.ai | Empty |
| `RESTAURANT_SERVICE_URL` | Restaurant Service address | `http://localhost:8080` |
| `KEYCLOAK_ISSUER_URI` | Keycloak realm URL | `http://localhost:8180/realms/craveit` |
| `FRONTEND_URL` | Allowed frontend origin | `http://localhost:5173` |
| `PORT` | Application port | `8081` |

Each developer has their own key. Never commit `.env` or credentials to Git. See the environment variable table in [docs/overlamning.md](../docs/overlamning.md#miljövariabler-och-hemligheter) for the full list of project variables.

The key defaults to empty, so the service starts without it. The AI call then fails and the fallback takes over.

### 2. Start Infrastructure

From the project root:

```bash
docker compose up -d
```

This starts MySQL on port `3307` and Keycloak on port `8180`.

### 3. Start the Restaurant Service

The AI service has no data of its own. Start the Restaurant Service first and import the dataset as described in its [README](../restaurant-service/README.md).

### 4. Run the Application

```bash
cd ai-recommendation-service
mvn spring-boot:run
```

### 5. Verify

```bash
curl http://localhost:8081/health
```

The recommendation endpoint requires a token. Log in through the frontend, open Developer Tools, and copy the bearer token from an authenticated request:

```bash
curl -X POST http://localhost:8081/api/recommendations \
  -H "Authorization: Bearer <access_token>" \
  -H "Content-Type: application/json" \
  -d '{"query":"pizza","city":"Stockholm","maxPrice":200,"allergens":[]}'
```

Further examples are available in [requests.http](../requests.http).

## Testing

From the project root:

```bash
mvn -f ai-recommendation-service/pom.xml test
```

The service has 21 tests. None of them call the AI provider. HTTP clients are tested with `MockRestServiceServer`, and the AI client is replaced by a lambda, which is possible because `AiClient` is an interface with a single method.

Tests therefore cost nothing and need no network access.

## Docker

From the project root:

```bash
docker build -t craveit-ai-service ./ai-recommendation-service
```

The Dockerfile uses a multi-stage build with Maven and Java 25.

## Deployment

The service is deployed as a Docker container. See the deployment section in the [Restaurant Service README](../restaurant-service/README.md#deployment) for where the other components are hosted.

The following environment variables must be set in the hosting platform, since `.env` is not deployed:

- `ONEMIN_API_KEY`
- `RESTAURANT_SERVICE_URL`
- `KEYCLOAK_ISSUER_URI`
- `FRONTEND_URL`

## Current Limitations

- **Allergens cannot be guaranteed.** The database holds only dish names, descriptions and prices, no ingredients. The AI can reject dishes that obviously contain an allergen, but it cannot know what is in a dish called only "Lasagne". The interface tells users to always ask the restaurant.
- **Free text does not filter the database.** It only guides the AI's selection among the 20 restaurants already fetched. If no pizzeria is among the 20 highest-rated, the AI cannot recommend pizza.
- **The AI does not answer identically every time.** The same search can produce a different selection. What is deterministic is that a given selection is always sorted the same way.
- **Cost grows with prompt size.** The prompt limits exist for that reason, and credits need to be monitored.