# Task 1 — Nginx Load Balancing with 4 Spring Boot Servers

## What this demonstrates
One Nginx reverse proxy distributes incoming HTTP requests across four independent Spring Boot containers (`app1` to `app4`) using Nginx's default round-robin upstream algorithm.

## Requirements
- IntelliJ IDEA
- JDK 17
- Maven 3.9+ (or use IntelliJ's bundled Maven)
- Docker Desktop with Docker Compose

## Run with Docker (recommended)
Open this folder in IntelliJ IDEA, then open its Terminal and run:

```bash
docker compose up --build -d
docker compose ps
```

Open `http://localhost:8088/api/hello` or `http://localhost:8088/health`.
Send multiple requests to `/api/hello`; the `instance` field should rotate among server-1, server-2, server-3 and server-4. The order can vary if a container is restarting or unavailable.

## Useful commands
```bash
docker compose logs -f nginx
docker compose logs -f app1
docker compose down
```

## Run one server directly from IntelliJ
Run `NginxDemoApplication`. It listens on port 8080 and returns `local-instance`.
To test four local JVM processes without Docker, create four run configurations with environment variables `SERVER_PORT=8081,8082,8083,8084` and `INSTANCE_NAME=server-1,server-2,server-3,server-4` respectively. You would then need to change the Nginx upstream to the host-accessible ports.

## Project layout
- `src/main/java`: Spring Boot application and endpoints
- `nginx/default.conf`: Nginx reverse proxy and four-server upstream
- `Dockerfile`: builds the application image
- `docker-compose.yml`: starts four app containers and Nginx

## Troubleshooting
- If port 8088 is busy, change the left side of `"8088:80"` in `docker-compose.yml`.
- If Docker Desktop is not running, start it before running Compose.
- First build needs internet access to download Maven dependencies and Docker images.
- Check `docker compose ps` and logs if a service is unhealthy or not starting.

## Verify
The included Maven test checks `/health`. Run `mvn test` (or use IntelliJ Maven > Lifecycle > test).
