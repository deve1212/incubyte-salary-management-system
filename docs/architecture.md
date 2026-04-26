# Architecture and Trade-offs

## System overview

```mermaid
flowchart LR
  hrManager[HRManager] --> ui[ReactUI]
  ui -->|REST JSON| api[RailsAPI]
  api --> db[(SQLite)]
  api --> metrics[SalaryMetricsService]
  api --> calc[SalaryCalculator]
  api --> seeds[SeedPipeline]
  seeds --> db
```

## Why this design

- Rails API keeps CRUD and salary logic simple and testable.
- React + Vite gives fast iteration for a practical HR-facing UI.
- SQLite is enough for assessment scale and local reproducibility.
- Service objects (`SalaryMetricsService`, `SalaryCalculator`) keep controllers thin.

## Scale considerations for 10,000 employees

- Employee list endpoint supports pagination, filtering, and search.
- Indexes added for frequent query columns (`country`, `job_title`, composite, and unique email).
- Seeding uses batch inserts (`insert_all`) to reduce per-row overhead.

## Key trade-offs

- Chose offset/limit pagination for simplicity over cursor pagination.
- Used plain REST + JSON without auth in this assessment scope.
- Kept salary values serialized as strings with 2 decimals for precision-safe client rendering.
