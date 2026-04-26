# Employee Salary API (Rails)

API-only Ruby on Rails application for the Incubyte Salary Management Kata.

## Setup

```bash
cd employee-salary-api
bundle install
bundle exec rails db:setup
bundle exec rails server
```

The server runs on `http://localhost:3000` by default.

## Running tests

```bash
cd employee-salary-api
bundle exec rspec
```

## API reference

All responses are JSON unless noted.

### Employees CRUD

#### List employees

- **GET** `/employees`
- **200 OK** → array of employees

Example:

```bash
curl -s http://localhost:3000/employees
```

#### Get an employee

- **GET** `/employees/:id`
- **200 OK** → employee JSON
- **404 Not Found** → `{ "error": "Not found" }`

Example:

```bash
curl -s http://localhost:3000/employees/1
```

#### Create an employee

- **POST** `/employees`
- **Body**: `{ "employee": { "full_name": "...", "job_title": "...", "country": "...", "salary": "1000.00" } }`
- **201 Created** → created employee JSON
- **400 Bad Request** (missing required params) → `{ "error": "Bad request" }`
- **422 Unprocessable Entity** (validation errors) → `{ "errors": { ... } }`

Example:

```bash
curl -s -X POST http://localhost:3000/employees \
  -H "Content-Type: application/json" \
  -d '{"employee":{"full_name":"Ada Lovelace","job_title":"Engineer","country":"India","salary":"1000.00"}}'
```

#### Update an employee

- **PUT** `/employees/:id`
- **Body**: `{ "employee": { ... } }`
- **200 OK** → updated employee JSON
- **404 Not Found** → `{ "error": "Not found" }`
- **400 Bad Request** (missing required params wrapper) → `{ "error": "Bad request" }`
- **422 Unprocessable Entity** → `{ "errors": { ... } }`

Example:

```bash
curl -s -X PUT http://localhost:3000/employees/1 \
  -H "Content-Type: application/json" \
  -d '{"employee":{"full_name":"New Name"}}'
```

#### Delete an employee

- **DELETE** `/employees/:id`
- **204 No Content**
- **404 Not Found** → `{ "error": "Not found" }`

Example:

```bash
curl -i -X DELETE http://localhost:3000/employees/1
```

### Salary calculation

#### Calculate net salary for an employee

- **GET** `/employees/:id/salary_calculation`
- **200 OK** → `{ "gross": "1000.00", "tds": "100.00", "net": "900.00" }`
- **404 Not Found** → `{ "error": "Not found" }`

Deduction rules:
- India: 10% TDS
- United States: 12% TDS
- All other countries: 0%

Example:

```bash
curl -s http://localhost:3000/employees/1/salary_calculation
```

### Salary metrics

#### Metrics by country

- **GET** `/salary_metrics/by_country?country=India`
- **200 OK** → `{ "country": "India", "min": "100.00", "max": "200.00", "average": "150.00" }`
- **404 Not Found** (no employees) → `{ "error": "Not found" }`
- **400 Bad Request** (missing query param) → `{ "error": "Bad request" }`

Example:

```bash
curl -s "http://localhost:3000/salary_metrics/by_country?country=India"
```

#### Metrics by job title

- **GET** `/salary_metrics/by_job_title?job_title=Engineer`
- **200 OK** → `{ "job_title": "Engineer", "average": "150.00" }`
- **404 Not Found** (no employees) → `{ "error": "Not found" }`
- **400 Bad Request** (missing query param) → `{ "error": "Bad request" }`

Example:

```bash
curl -s "http://localhost:3000/salary_metrics/by_job_title?job_title=Engineer"
```

## Implementation details (AI usage)

This project was built using strict **TDD (red → green → refactor)** with frequent commits. AI was used to:
- scaffold the Rails API app and test tooling (RSpec/FactoryBot/Shoulda Matchers)
- draft request specs and service specs for endpoints
- implement minimal code to satisfy specs, then refactor to keep controllers thin
- generate and refine the README and document trade-offs

### What was accepted/modified

- **Accepted**: API-only Rails structure, RSpec-based tests, service objects (`SalaryCalculator`, `SalaryMetricsService`), JSON error payload shape.
- **Modified**: Removed `currency` from salary calculation response after deciding it was unnecessary.
- **Skipped**: CORS configuration step (as requested).

### Trade-offs

- **Money in JSON**: monetary values are returned as **2-decimal strings** because JSON does not have a decimal type; internally, calculations use `BigDecimal` and are rounded to 2dp.
- **Error handling**: global `rescue_from` in `ApplicationController` standardizes 404/400 JSON errors.

# Employee Salary API

Rails API-only application for the Incubyte Salary Management Kata.

## Setup

```bash
cd employee-salary-api
bundle install
bundle exec rails db:setup
bundle exec rails server
```

## Running tests

```bash
cd employee-salary-api
bundle exec rspec
```

## Implementation details (AI usage log)

### Phase 1 — scaffold + test tooling

- **Prompt used**: “Ruby on Rails Employee Salary API” (scaffold Rails API-only app, add RSpec tooling, commit).
- **What AI did**:
  - Installed a compatible Ruby/Rails toolchain and generated the Rails API app under `employee-salary-api/`.
  - Added RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configured `.rspec` and `spec/rails_helper.rb`.
  - Ensured SQLite DB files are ignored and removed unneeded scaffold artifacts (Docker/minitest leftovers).

### Phase 2 — Employee model (TDD)

- **Prompt used**: “Employee Model — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote model validation specs first.
  - Added `Employee` model + migration (salary `decimal(10,2)`), validations, and Faker factory.

### Phase 3 — Employee CRUD endpoints (TDD)

- **Prompt used**: “Employee CRUD Endpoints — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote request specs first for all CRUD actions and edge cases.
  - Implemented `EmployeesController` + `resources :employees` routes.

### Phase 4 — Salary calculation endpoint (TDD)

- **Prompt used**: “Salary Calculation Endpoint — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote request specs + service specs first.
  - Implemented `SalaryCalculator` service (BigDecimal math, 2dp serialization) and `GET /employees/:id/salary_calculation`.
  - Removed `currency` from the response when it was deemed unnecessary (updated service + specs).

### Phase 5 — Salary metrics endpoints (TDD)

- **Prompt used**: “Salary Metrics Endpoints — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote service + request specs first.
  - Implemented `SalaryMetricsService` using ActiveRecord aggregates and `SalaryMetricsController` endpoints:
    - `GET /salary_metrics/by_country?country=...`
    - `GET /salary_metrics/by_job_title?job_title=...`
  - “No matches” returns HTTP 404 (via `ActiveRecord::RecordNotFound`).

### Phase 6 — Error handling & refinement (TDD)

- **Prompt used**: “Error Handling & Refinement” (global rescues + request specs).
- **What AI did**:
  - Added request specs asserting JSON error payloads for:
    - `ActiveRecord::RecordNotFound` → HTTP 404 `{ "error": "Not found" }`
    - `ActionController::ParameterMissing` → HTTP 400 `{ "error": "Bad request" }`
  - Implemented global `rescue_from` handlers in `ApplicationController` and removed local per-controller rescues.
