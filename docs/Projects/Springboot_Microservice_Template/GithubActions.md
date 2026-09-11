# GitHub Actions

This template includes a basic GitHub Actions workflow used to automatically build, test, and package the service whenever changes are pushed to `main` or included in a pull request targeting `main`.

## PostgreSQL Test Service

The workflow starts a temporary PostgreSQL container for the duration of the build.

```yaml
services:
  postgres:
    image: postgres:16
```

This database exists only inside the GitHub Actions runner and is deleted when the workflow finishes.

The workflow creates the required service database role and schema before running the application tests.

This allows Spring Boot and Flyway to operate against a real PostgreSQL instance during CI rather than requiring access to an external development database.

### Maven Build and Tests

The project is built and tested using:

```mvn clean verify```

This compiles the application and runs the Maven verification lifecycle, including automated tests.

If the application cannot compile, tests fail, Flyway cannot run, or the Spring application context cannot start successfully, the workflow fails.