#  Architecture

This template uses a layered clean-architecture approach intended to keep business logic independent from frameworks, databases, and HTTP concerns.

Knowledge of other layers/dependency on other layers goes as such: <br>
data <- application <- domain <br>
<sub>Being that data will make calls to application, application will make calls to domain and domain should not know about anything other then pure java and should make no calls to other layers ever. Standard clean architecture things.</sub>

Some modifications have been made from standard clean architecture such as how models are store and shared between layers, for more information see the breakdown below.


## Folder Structure

starting at src/main/java/zdmicroservices/springboot/template <br>

- data
  - database
    - adapter
    - entities
    - mappers
    - repos
  - web
    - controllers
    - dtos
    - mappers
    - wrappers
- application
  - commands
  - handlers
  - models
  - usecases
- domain
  - models
  - utilities
  - validators

### Data Layer

- data
  - database
    - adapter
    - entities
    - mappers
    - repos
  - web
    - controllers
    - dtos
    - mappers
    - wrappers

The data package contains adapters manage data from or to external systems such as database persistence and HTTP/API access.

|Folder|Purpose|
|---|---|
|database| Contains PostgreSQL/JPA-specific implementation details   |
|adapter|Contains persistence adapters responsible for interacting with repositories and exposing database functionality to the application layer|
|entities| Contains JPA entities representing database tables  |
|mappers| Contains mappings between persistence entities and application objects   |
|repos|Contains Spring Data JPA repositories   |
|web| Contains HTTP/API-specific code  |
|controllers| Contains Spring REST controllers  |
|dtos| Contains objects representing API requests and responses.  |
|mappers| Contains mappings between persistence entities and application objects  |
|wrappers| Contains shared API response structures  |

### Application Layer

- application
  - commands
  - handlers
  - models
  - usecases

The application layer defines what the service can do. This is really the meat and potatoes of the applicaiton's logic. To alleviate the overhead some clean implementations have, application is responsible for the shape of data using the models. The data layer will convert from DTO objects to and from application layer objects using mapper classes.

|Folder|Purpose|
|---|---|
|commands|Contains objects representing input for application operations|
|handlers|Contains implementations of application use cases and coordinates domain/business logic|
|models|Contains application-specific models and query results that do not belong directly to the domain|
|usecases|Contains interfaces describing operations supported by the application|

### Domain Layer

- domain
  - models
  - utilities
  - validators

The domain package contains the core business rules and domain-specific rules of the service. This layer should remain as pure java logic, it should never be aware of objects and concerns from higher layers. I like to imagine that in a bored room this is the layer where you could open files and discuss domain logic with a non engineering person based purely on the shared knowledge of the bussiness domain. 

Under the current structure most models are held under the applicaiton layer, to alleviate the overhead some clean implementations have, domain should only have it's own models when absoluetly necessary. Otherwise all model shapes should be handled at the applicaiton level and either domain functions should use those types, or even better, domain functions should take a set parameter list of pure java objects allowing for some to be null based on what bussiness rule it is testing for, overloading where needed.

|Folder|Purpose|
|---|---|
|models|THIS SHOULD RARELY BE USED! Contains core business objects and their business rules|
|utilities|Contains reusable domain-specific helper logic|
|validators|Contains reusable business validation logic|