# Architecture Overview

## Frontend

- Flutter super app with modular features:
  - auth
  - confession
  - campus_driver
  - notifications

## Backend

- Modular monolith as the initial architecture.
- Domain boundaries enforced at module level.
- One API service plus one async worker where needed.

## Data and Infra

- Primary relational database (for core data)
- Optional Redis cache/queue (for burst handling and jobs)
- Object storage for media uploads

## Evolution Path

Extract microservices only when there is proven scaling or team ownership pressure.
