# Getting Started with the Template

Create a new repository using the ZD Springboot Microservice Template as the template for your new repo.

Download a copy of your new repo.

Ensure that you already have a PostgreSQL database available, or create one locally using Docker:

```bash
docker run -d \
--name postgres \
-e POSTGRES_DB=shared \
-e POSTGRES_USER=postgres \
-e POSTGRES_PASSWORD=postgres \
-p 5432:5432 \
-v postgres_data:/var/lib/postgresql/data \
postgres:16
```

This creates:

- **Host:** localhost
- **Port:** 5432
- **Database:** shared
- **Username:** postgres
- **Password:** postgres

Verify that the container is running with:

```bash
docker ps
```

Or connect directly using:

```bash
docker exec -it postgres psql -U postgres -d shared
```

Change the following folders/files to match your new service:

- `src/main/java/zdmicroservices/springboot/template`
- `src/main/java/zdmicroservices/springboot/template/TemplateApplication.java`
- `src/main/resources/application.yaml`
- `pom.xml`
- `README.md`

Connect to the database using either DBeaver or Docker.

Using Docker:

```bash
docker exec -it postgres psql -U postgres -d shared
```

Then create the service-specific database role and schema:

```sql
-- Create new role
CREATE ROLE servicename_owner
WITH LOGIN
PASSWORD 'change-me';

-- Create new schema
CREATE SCHEMA servicename
AUTHORIZATION servicename_owner;

-- Permissions
GRANT CONNECT ON DATABASE shared TO servicename_owner;
GRANT USAGE, CREATE ON SCHEMA servicename TO servicename_owner;
```

Replace the startup banner in:

`src/main/resources/banner.txt`

For consistency, I usually use:

[Manytools ASCII Banner Generator](https://manytools.org/hacker-tools/ascii-banner/)

with the **ANSI SHADOW** font.

Below the banner, I use custom subtext where every letter is separated by one space and every word by three spaces:

```text
M A D E   B Y   Z A C H A R Y   K I N G C A D E
```

Build the Docker image to test the new service:

```bash
sudo docker build -t servicename .
```

After it builds successfully, run it:

```bash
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

Delete `TEMPLATE_README.md`.

Make the first commit once the service is working.