## Core Philosophy
This document defines coding, structure, and design standards for Java Spring Boot services.
These are the standard I will be using unless stated otherwise within a given project.

## Core Tenants
- Code should be easy to read first, efficient second
- Prefer explicit over implicit
- Prefer simple over abstract
- Avoid premature optimization
- Avoid unnecessary complexity
- Do not mix responsibilities across layers
- Only introduce abstractions when they serve the architecture

## Naming Conventions
Use Verbose, descriptive and, readable names over short names. Never num, x, y type things.

## Casings
For casing and other naming type conventions we will be using the TBD linter and following it's set of rules. Using a linter makes it easier to keep track of these rules as I am not perfect at following even my own rules all the time.

Project Structure
Use a layered CLEAN style architecture following the below layout:

adapter/
application/
domain/
Layer Responsibilities
adapter
HTTP/persistence/config concerns
Map request → command/use case call
Map application result → response DTO (never return entities directly)