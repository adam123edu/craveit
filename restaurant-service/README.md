# CraveIT – Restaurant Service

## Overview

Restaurant Service is a backend microservice of CraveIT responsible for retrieving and filtering restaurant and dish data.

It provides a REST API used by the [Frontend](../frontend/) and the [AI Recommendation Service](../ai-recommendation-service/). Restaurant and dish data is stored in a MySQL database.

The service is part of the CraveIT monorepository.

## Features

- Retrieve restaurants and dishes.
- Filter restaurants by city.
- Search dishes by name and price range.
- Search restaurants with matching dishes based on city and maximum price.
- Provide restaurant details, including ratings.
- JWT authentication through Keycloak.
- Health check endpoint.

## Tech Stack

- Java 25
- Spring Boot 4.0.6
- Spring Web MVC
- Spring Data JPA / Hibernate
- Spring Security / OAuth2
- MySQL
- Keycloak
- Maven
- Docker
- JUnit 5 / Testcontainers

## Project Structure

```text
restaurant-service/
├── src/
│   ├── main/
│   │   ├── java/se.edugrade.java25.restaurant/
│   │   │   ├── config/
│   │   │   ├── controller/
│   │   │   ├── dto/
│   │   │   ├── entity/
│   │   │   ├── mapper/
│   │   │   ├── repository/
│   │   │   └── service/
│   │   └── resources/
│   └── test/
├── Dockerfile
├── pom.xml
└── README.md
```

The service follows a layered architecture:

```mermaid
flowchart LR
    Client[Frontend / AI Service] --> Controller
    Controller --> Service
    Service --> Repository
    Repository --> MySQL[(MySQL)]
```

## Database

The service uses two main database tables:

- `restaurants` – restaurant name, city, address, category, website and rating.
- `dishes` – dish name, description, price and restaurant reference.

The relationship between restaurants and dishes is one-to-many.

The project uses a predefined dataset covering Stockholm and Uppsala. Restaurant ratings are fictional and intended for demonstration purposes.

## REST API

Base URL: `http://localhost:8080`

### Restaurants

| Method | Endpoint | Description | Auth |
|---|---|---|---|
| GET | `/api/restaurants` | Get all restaurants | Public |
| GET | `/api/restaurants?city=Stockholm` | Filter restaurants by city | Public |
| GET | `/api/restaurants/{id}` | Get restaurant by ID | Public |
| GET | `/api/restaurants/search?city=Stockholm&maxPrice=200` | Get restaurants with matching dishes | Public |

The restaurant search endpoint requires two query parameters:

- `city` – restaurant location.
- `maxPrice` – maximum dish price in SEK.

Only dishes within the specified price limit are included in the search response.

### Dishes

| Method | Endpoint | Description | Auth |
|---|---|---|---|
| GET | `/api/dishes` | Get all dishes | Public |
| GET | `/api/dishes/{id}` | Get dish by ID | Public |
| GET | `/api/dishes/search` | Search dishes by name and price range | JWT |

The dish search endpoint supports three optional query parameters:

- `dishName` – case-insensitive partial name match.
- `minPrice` – minimum dish price.
- `maxPrice` – maximum dish price.

Example:

```http
GET /api/dishes/search?dishName=pizza&minPrice=100&maxPrice=200
Authorization: Bearer <access_token>
```

### Example Response

Request:

```http
GET /api/restaurants/search?city=Stockholm&maxPrice=200
```

Illustrative response:

```json
[
  {
    "id": 1,
    "name": "Example Restaurant",
    "city": "Stockholm",
    "address": "Example Street 1",
    "category": "Italian",
    "website": "https://example.com",
    "rating": 4.5,
    "dishes": [
      {
        "id": 10,
        "name": "Margherita",
        "description": "Tomato sauce and mozzarella",
        "price": 129.00
      }
    ]
  }
]
```

### Health Check

Public endpoint:

```http
GET /health
```

Response:

```json
{
  "name": "restaurant-service",
  "status": "UP",
  "code": 200
}
```

This endpoint indicates that the application is running. It does not verify database connectivity.

### HTTP Status Codes

| Status | Description |
|---|---|
| `200 OK` | Successful request |
| `400 Bad Request` | Missing required parameters, invalid values or invalid price range |
| `401 Unauthorized` | Missing or invalid JWT for a protected endpoint |
| `404 Not Found` | Restaurant or dish with the specified ID does not exist |

Search requests without matching results return an empty list.

## Authentication and Security

The service uses Spring Security as an OAuth2 Resource Server to validate JWT tokens issued by Keycloak.

Restaurant endpoints, the health check and basic dish retrieval are publicly accessible. The `/api/dishes/search` endpoint requires a valid JWT token.

CORS is configured to allow GET requests from the configured frontend origin.

### Keycloak Configuration

Keycloak is configured automatically when started through Docker Compose using the provided [realm configuration](../keycloak/craveit-realm.json).

| Setting | Value |
|---|---|
| Keycloak URL | `http://localhost:8180` |
| Realm | `craveit` |
| Client ID | `craveit-frontend` |
| Issuer URI | `http://localhost:8180/realms/craveit` |

The realm includes predefined users for local development.

To test a protected endpoint:

1. Start Keycloak and the frontend.
2. Log in using a local test account.
3. Open the browser Developer Tools and navigate to the Network tab.
4. Find an authenticated API request and copy its bearer token from the Authorization header.
5. Use the token in an API request.

Example:

```bash
curl -H "Authorization: Bearer <access_token>" \
  "http://localhost:8080/api/dishes/search?dishName=pizza"
```

The frontend client uses browser-based authentication. Direct Access Grants are disabled.

## Getting Started

### Prerequisites

- Java 25
- Maven
- Docker and Docker Compose

### 1. Configure Environment Variables

Create a `.env` file in the project root using [`.env.example`](../.env.example) as a template.

| Variable | Description | Default value |
|---|---|---|
| `DB_USERNAME` | Database username | Required |
| `DB_PASSWORD` | Database password | Required |
| `DB_ROOT_PASSWORD` | MySQL root password | Required for Docker Compose |
| `DB_URL` | Database connection URL | `jdbc:mysql://localhost:3307/craveit` |
| `KEYCLOAK_ISSUER_URI` | Keycloak realm URL | `http://localhost:8180/realms/craveit` |
| `FRONTEND_URL` | Allowed frontend origin | `http://localhost:5173` |
| `PORT` | Application port | `8080` |

Never commit `.env` files or credentials to Git.

### 2. Start MySQL and Keycloak

Run from the project root:

```bash
docker compose up -d
```

Docker Compose starts the following infrastructure:

| Service | Local port |
|---|---|
| MySQL | 3307 |
| Keycloak | 8180 |

Restaurant Service is started separately and runs on port `8080` by default.

### 3. Run the Application

Navigate to the Restaurant Service directory:

```bash
cd restaurant-service
```

Ensure that the required environment variables are available to the application. They can be configured directly or provided through a local `.env` file in the working directory.

Start the application:

```bash
mvn spring-boot:run
```

Hibernate automatically creates or updates the database tables on startup using `ddl-auto: update`.

Wait until the application has started successfully before importing the dataset.

### 4. Initialize the Database

Import the following SQL files located in the project root into the `craveit` database:

1. [`CraveIT_Stockholm_UPPDATERAD_SLUTGILTIG_v3.sql`](../CraveIT_Stockholm_UPPDATERAD_SLUTGILTIG_v3.sql)
2. [`CraveIT_Uppsala_UPPDATERAD_SLUTGILTIG_v3.sql`](../CraveIT_Uppsala_UPPDATERAD_SLUTGILTIG_v3.sql)
3. [`CraveIT_restaurant_ratings.sql`](../CraveIT_restaurant_ratings.sql)

The rating script must be imported after the restaurant and dish data.

The files can be imported using a database client such as DataGrip or the MySQL client inside the Docker container.

For example, run the following commands from the project root:

```bash
docker cp CraveIT_Stockholm_UPPDATERAD_SLUTGILTIG_v3.sql craveit-mysql:/tmp/stockholm.sql

docker cp CraveIT_Uppsala_UPPDATERAD_SLUTGILTIG_v3.sql craveit-mysql:/tmp/uppsala.sql

docker cp CraveIT_restaurant_ratings.sql craveit-mysql:/tmp/ratings.sql
```

Open the MySQL client:

```bash
docker exec -it craveit-mysql mysql -u root -p craveit
```

Enter the password configured as `DB_ROOT_PASSWORD` and execute:

```sql
SOURCE /tmp/stockholm.sql;
SOURCE /tmp/uppsala.sql;
SOURCE /tmp/ratings.sql;
```

Verify that the data has been imported:

```sql
SELECT COUNT(*) FROM restaurants;
SELECT COUNT(*) FROM dishes;
```

### 5. Verify the Application

Check the application status:

```bash
curl http://localhost:8080/health
```

Verify database connectivity and data retrieval:

```bash
curl http://localhost:8080/api/restaurants
```

Additional API requests are available in:

- [`backend-requests.http`](../backend-requests.http)
- [`requests.http`](../requests.http)

## Testing

Run the tests from the `restaurant-service` directory:

```bash
mvn test
```

Run the complete build and verification:

```bash
mvn clean verify
```

The project includes unit, controller, security and repository integration tests.

Docker must be running for integration tests that use Testcontainers.

## Docker

Build the Docker image from the `restaurant-service` directory:

```bash
docker build -t craveit-restaurant-service .
```

The Dockerfile uses a multi-stage build with Maven and Java 25.

## Deployment

The deployed CraveIT environment uses the following hosting platforms:

| Component | Platform |
|---|---|
| Restaurant Service | Render |
| MySQL | Railway |
| Keycloak | Railway |
| Frontend | Render |

Restaurant Service is deployed as a Docker container.

The following environment variables must be configured in the deployment environment:

- `DB_URL`
- `DB_USERNAME`
- `DB_PASSWORD`
- `KEYCLOAK_ISSUER_URI`
- `FRONTEND_URL`

The application port can be configured using the `PORT` environment variable.

Database credentials must be stored securely in the hosting platform's environment settings.

## Current Limitations

- The REST API is read-only.
- Restaurant ratings are fictional.
- Restaurant and dish data is limited to the predefined dataset.
- AI recommendations are handled separately by the AI Recommendation Service.