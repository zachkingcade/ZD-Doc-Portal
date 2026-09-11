# Docker

This template includes a `Dockerfile` used to package the Spring Boot service into a portable container image.

The PostgreSQL database is not managed by this service's Dockerfile. Database infrastructure is expected to exist separately.

## Dockerfile

The Dockerfile uses a multi-stage build.

The first stage uses Maven and Java to build the application. <br>
The second stage contains only the Java runtime and the compiled application.

## Build the Image

From the project root, run:
```
docker build -t servicename .
```
Once built run the following to run the newly built image
```
docker run --rm \
  --name servicename \
  -p 8080:8080 \
  -e DB_HOST=host.docker.internal \
  -e DB_PORT=5432 \
  -e DB_NAME=shared \
  -e DB_SCHEMA=servicename \
  -e DB_USERNAME=servicename_owner \
  -e DB_PASSWORD=change-me \
  --add-host=host.docker.internal:host-gateway \
  servicename
```
The application can then be accessed at `http://localhost:8080`

## Database Configuration
The following variables can be changed when running:
DB_HOST <br>
DB_PORT <br>
DB_NAME <br>
DB_SCHEMA <br>
DB_USERNAME <br>
DB_PASSWORD <br>