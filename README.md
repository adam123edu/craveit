# CraveIT

## Overview

CraveIT is a web application that helps users find restaurants and dishes in Stockholm and Uppsala based on their food preferences, location and budget.

**Live application:** [CraveIT](https://craveit-frontend-jz49.onrender.com/)

## Features

- Search for restaurants and dishes.
- Filter results by city and maximum price.
- View menus, prices, ratings and images.
- AI-powered recommendations based on food preferences, allergies and dietary choices.
- User authentication through Keycloak.
- Fallback results when the AI provider is unavailable.
- Light and dark mode.

## Tech Stack

| Area | Technologies |
|---|---|
| Frontend | React, TypeScript, Vite, npm |
| Backend | Java 25, Spring Boot 4.0.6, Spring Data JPA, Maven |
| Security | Spring Security, OAuth2, JWT, Keycloak |
| Database | MySQL, PostgreSQL |
| AI | 1min.ai |
| Testing | JUnit, Mockito, Testcontainers |
| Infrastructure | Docker, Docker Compose, GitHub Actions, Render, Railway |

## System Architecture

CraveIT consists of a frontend, two backend microservices, MySQL for restaurant data and Keycloak for authentication. PostgreSQL is used by Keycloak in the hosted environment.

```mermaid
flowchart TD
    F[Frontend]
    R[Restaurant Service]
    A[AI Recommendation Service]
    K[Keycloak]
    DB[(MySQL)]
    PG[(PostgreSQL - Railway)]
    AI[1min.ai]

    F -->|REST API| R
    F -->|REST API with JWT| A
    F -->|Authentication| K
    A -->|Restaurant data| R
    A -->|AI request| AI
    A -.->|JWT validation| K
    R --> DB
    K -->|Production database| PG
```

AI recommendations are based on restaurant and dish data from our own database. The backend validates the recommendations and sorts the results by rating.

## Project Structure

```text
CraveIT/
├── frontend/
├── restaurant-service/
├── ai-recommendation-service/
├── keycloak/
├── docs/
├── .github/workflows/
├── docker-compose.yml
├── .env.example
└── README.md
```

The SQL files are stored in the project root. Detailed project structures are available in each service's README.

## Getting Started

### Prerequisites

- Java 25 and Maven
- Docker and Docker Compose
- Node.js 22 (minimum 22.22.2) and npm
- A 1min.ai API key for AI recommendations

### 1. Configure Environment Variables

Create a `.env` file in the project root:

```bash
cp .env.example .env
```

Configure the database credentials.

Create a `.env` file in `restaurant-service/` with the same database credentials and a `.env` file in `ai-recommendation-service/` with your AI API key.

### Environment Variables

| Variable | Description / Local default |
|---|---|
| `DB_USERNAME` | Database username |
| `DB_PASSWORD` | Database password |
| `DB_ROOT_PASSWORD` | MySQL root password |
| `DB_URL` | `jdbc:mysql://localhost:3307/craveit` |
| `ONEMIN_API_KEY` | API key for 1min.ai |
| `RESTAURANT_SERVICE_URL` | `http://localhost:8080` |
| `KEYCLOAK_ISSUER_URI` | `http://localhost:8180/realms/craveit` |
| `FRONTEND_URL` | `http://localhost:5173` |
| `PORT` | 8080 for Restaurant Service, 8081 for AI Service |
| `VITE_RESTAURANT_API_URL` | Restaurant Service URL |
| `VITE_AI_API_URL` | AI Recommendation Service URL |
| `VITE_KEYCLOAK_URL` | Keycloak URL |
| `KC_BOOTSTRAP_ADMIN_USERNAME` | Keycloak administrator username |
| `KC_BOOTSTRAP_ADMIN_PASSWORD` | Keycloak administrator password |

Frontend variables can be configured in `frontend/.env.local`. Keycloak administrator variables are configured through Docker Compose.

Never commit `.env` files, credentials or API keys to Git.

### 2. Start Infrastructure

From the project root:

```bash
docker compose up -d
```

This starts MySQL and Keycloak and imports the `craveit` realm.

### 3. Start Restaurant Service

```bash
cd restaurant-service
mvn spring-boot:run
```

### 4. Import Restaurant Data

Once the Restaurant Service is running, import the following SQL files in order:

1. `CraveIT_Stockholm_UPPDATERAD_SLUTGILTIG_v3.sql`
2. `CraveIT_Uppsala_UPPDATERAD_SLUTGILTIG_v3.sql`
3. `CraveIT_restaurant_ratings.sql`
4. `CraveIT_image_urls.sql`

Follow the import instructions in the [Restaurant Service README](restaurant-service/README.md), using the same import method for the image URL script. The `image_url` columns must exist before importing the image URLs.

### 5. Start AI Recommendation Service

Open a new terminal from the project root:

```bash
cd ai-recommendation-service
mvn spring-boot:run
```

### 6. Start Frontend

Open a new terminal from the project root:

```bash
cd frontend
npm ci
npm run dev
```

Open `http://localhost:5173` in your browser.

### Local Service Addresses

| Component | Address |
|---|---|
| Frontend | `http://localhost:5173` |
| Restaurant Service | `http://localhost:8080` |
| AI Recommendation Service | `http://localhost:8081` |
| Keycloak | `http://localhost:8180` |
| MySQL | `localhost:3307` |

Guests can use the standard restaurant search. AI recommendations require authentication through Keycloak and a valid JWT.

## Building and Testing

### Backend

From the project root:

```bash
mvn -f restaurant-service/pom.xml clean verify
mvn -f ai-recommendation-service/pom.xml clean verify
```

Docker must be running for integration tests using Testcontainers.

### Frontend

From the `frontend/` directory:

```bash
npm ci
npm test
npm run lint
npm run build
```

### Health Checks

```bash
curl http://localhost:8080/health
curl http://localhost:8081/health
```

API request examples are available in [requests.http](requests.http) and [backend-requests.http](backend-requests.http).

## CI/CD and Deployment

### Continuous Integration (CI)

GitHub Actions automatically runs the CI pipeline on pull requests targeting `main` and pushes to `main`.

The pipeline includes:

- Build and test both backend services.
- Test, lint and build the frontend.
- Build Docker images for both backend services.

See [ci.yml](.github/workflows/ci.yml).

### Continuous Deployment (CD)

Auto-Deploy is enabled in Render for the frontend and both backend services. Changes merged into `main` are automatically deployed after successful CI checks.

```mermaid
flowchart TD
    PR[Pull Request] --> CR[Code Review]
    CR --> M[Merge to main]
    M --> CI[GitHub Actions]
    CI --> C{CI passed?}
    C -->|Yes| CD[Render Auto-Deploy]
    C -->|No| E[Fix errors]
    E --> PR
    CD --> P[Production]
```

After deployment, verify that the application and backend services are running correctly.

### Hosting

| Component | Platform |
|---|---|
| Frontend (static site) | Render |
| Restaurant Service (Docker) | Render |
| AI Recommendation Service (Docker) | Render |
| MySQL | Railway |
| PostgreSQL (Keycloak database) | Railway |

Production environment variables are configured directly in Render and Railway.

## Current Limitations

- Restaurant data is limited to Stockholm and Uppsala.
- Restaurant ratings are fictional.
- Images from Unsplash are illustrative, not verified photos of the actual restaurants or dishes.
- AI recommendations may vary and depend on available API credits.
- Allergen information cannot be guaranteed.
- The restaurant API is read-only.

Users should always confirm ingredients and allergens directly with the restaurant.

## Documentation

### Technical Documentation

- [Frontend](frontend/README.md)
- [Restaurant Service](restaurant-service/README.md)
- [AI Recommendation Service](ai-recommendation-service/README.md)
- [Product Handover](docs/overlamning.md)

### Project Documentation

- [Product Vision](docs/produktvision.md)
- [Cost Estimate](docs/kostnadsforslag.md)
- [SWOT Analysis](docs/swot.md)
- [Definition of Done](docs/definition_of_done.md)
- [Sprint Documentation](docs/sprintar/)
- [Group Reflection](docs/gruppreflektion.md)
- [Maintenance Plan](docs/forvaltningsplan.md)

## Team

CraveIT was built by a team of five over four sprints in the Agile Java Developer program at Edugrade, using Scrum, Jira and pull requests with code review.

- Anna Chulkova ([achulkova](https://github.com/achulkova))
- Adam Chartoi ([adam123edu](https://github.com/adam123edu)) – AI Recommendation Service: recommendation endpoint, `AiClient` abstraction and 1min.ai client, AI ranking, client for the Restaurant Service, prompt size limits, fallback handling and the evaluation behind the choice of AI provider
- Catherine Peralta ([cathycperalta](https://github.com/cathycperalta))
- Gabriel Quinones ([geku12](https://github.com/geku12))
- Katia Sobredo ([Katiasobredo890-prog](https://github.com/Katiasobredo890-prog))

The original repository is maintained by the team; this is a public copy with full commit history.

