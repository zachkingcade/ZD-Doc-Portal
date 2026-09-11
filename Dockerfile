# ============================================================
# Stage 1: Build the MkDocs static website
# ============================================================

FROM python:3.12-slim AS builder

WORKDIR /app

# Install the exact MkDocs version used to build the site.
RUN pip install \
    --no-cache-dir \
    --disable-pip-version-check \
    mkdocs==1.6.1

# Copy the MkDocs configuration and documentation source.
COPY mkdocs.yml .
COPY docs ./docs

# Convert the Markdown files into static HTML/CSS/JavaScript.
RUN mkdocs build \
    --clean \
    --strict \
    --site-dir /app/site


# ============================================================
# Stage 2: Serve the generated static website
# ============================================================

FROM nginx:alpine-slim

# Remove the default Nginx welcome page.
RUN rm -rf /usr/share/nginx/html/*

# Copy only the generated website from the builder stage.
COPY --from=builder /app/site /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK \
    --interval=30s \
    --timeout=5s \
    --start-period=5s \
    --retries=3 \
    CMD wget --quiet --tries=1 --spider http://127.0.0.1/ || exit 1