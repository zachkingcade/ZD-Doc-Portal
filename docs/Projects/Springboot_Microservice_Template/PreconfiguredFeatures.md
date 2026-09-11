# Preconfigured Features

The template includes a small set of reusable features that are already configured and ready to use in new services.

## Exception Structure

Three base exception types are included to keep failures separated by architectural responsibility.

|Exception|Purpose|
|---|---|
|`DomainException`|Used when a business rule or domain invariant is violated|
|`ApplicationException`|Used for application/use-case level failures|
|`DataException`|Used for persistence, database, or other external data-access failures|

## API Response Wrapper

The template includes a standard API response wrapper under: <br>
data/web/wrappers<br>
The wrapper provides a consistent response format across API endpoints.
A typical response contains:

```
{
  "statusMessage": "Success",
  "metaData": {
    "requestDate": "2026-08-31",
    "requestTime": "12:45:00",
    "executionTimeMs": 24,
    "dataResponseCount": 2
  },
  "data": {}
}
```

This allows controllers to remain focused on accepting requests, invoking use cases, and returning results while maintaining a consistent API response structure throughout the service.