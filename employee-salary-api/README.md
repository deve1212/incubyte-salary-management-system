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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).
- **What AI did**:
  - Detected an environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.
  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.
  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.
  - Ensured SQLite database files are ignored in git.
  - Removed unneeded scaffold artifacts for this kata (Docker-related files, default minitest `test/` directory, and `public/robots.txt`).

### Phase 2 — Employee model (TDD)

- **Prompt used**: “Employee Model — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote model specs first (`spec/models/employee_spec.rb`) to drive validations (presence, salary > 0, and country not whitespace-only).
  - Generated `Employee` model and migration, then adjusted migration to set `salary` as `decimal(10,2)`.
  - Implemented validations in `app/models/employee.rb` (including a custom validator for whitespace-only `country`).
  - Added `spec/factories/employees.rb` using Faker.

### Phase 3 — Employee CRUD endpoints (TDD)

- **Prompt used**: “Employee CRUD Endpoints — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote request specs first (`spec/requests/employees_spec.rb`) to define CRUD behavior and status codes.
  - Implemented `EmployeesController` with `index/show/create/update/destroy`, strong params, and JSON responses.
  - Added `resources :employees` to `config/routes.rb`.

### Phase 4 — Salary calculation endpoint (TDD)

- **Prompt used**: “Salary Calculation Endpoint — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote request specs first (`spec/requests/salary_calculation_spec.rb`) to lock response shape and status codes.
  - Wrote unit specs for a dedicated service (`spec/services/salary_calculator_spec.rb`).
  - Implemented `SalaryCalculator` in `app/services/salary_calculator.rb` with named deduction-rate constants.
  - Added route `GET /employees/:id/salary_calculation` and implemented `EmployeesController#salary_calculation` which delegates to the service.
  - Removed `currency` from the salary calculation output when it was deemed unnecessary (updated service + specs).
- **Trade-offs/notes**:
  - Money values are serialized as **2dp strings** (JSON has no native decimal type); calculations are done with `BigDecimal` and rounded to 2dp.

### Phase 5 — Salary metrics endpoints (TDD)

- **Prompt used**: “Salary Metrics Endpoints — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote service + request specs first (`spec/services/salary_metrics_service_spec.rb`, `spec/requests/salary_metrics_spec.rb`).
  - Implemented `SalaryMetricsService` using ActiveRecord aggregates (`minimum`, `maximum`, `average`) and rounded/serialized values to **2dp strings**.
  - Added `SalaryMetricsController` with `by_country` and `by_job_title` actions (thin controller delegating to the service).
  - Added routes:
    - `GET /salary_metrics/by_country?country=...`
    - `GET /salary_metrics/by_job_title?job_title=...`
- **Trade-offs/notes**:
  - For “no matching employees”, the service raises `ActiveRecord::RecordNotFound` and the controller maps it to HTTP 404 (matches the chosen contract).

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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).
- **What AI did**:
  - Detected an environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.
  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.
  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.
  - Ensured SQLite database files are ignored in git.
  - Removed unneeded scaffold artifacts for this kata (Docker-related files, default minitest `test/` directory, and `public/robots.txt`).
- **Trade-offs/notes**:
  - Ruby/Rails toolchain setup is recorded here because it’s prerequisite work before TDD can start.

### Phase 2 — Employee model (TDD)

- **Prompt used**: “Employee Model — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote model specs first (`spec/models/employee_spec.rb`) to drive validations (presence, salary > 0, and country not whitespace-only).
  - Generated `Employee` model and migration, then adjusted migration to set `salary` as `decimal(10,2)`.
  - Implemented validations in `app/models/employee.rb` (including a custom validator for whitespace-only `country`).
  - Added `spec/factories/employees.rb` using Faker.
- **Trade-offs/notes**:
  - Kept business logic out of models beyond validations; calculation/metrics logic will live in service objects in later phases.

### Phase 3 — Employee CRUD endpoints (TDD)

- **Prompt used**: “Employee CRUD Endpoints — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote request specs first (`spec/requests/employees_spec.rb`) to define CRUD behavior and status codes.
  - Implemented `EmployeesController` with `index/show/create/update/destroy`, strong params, and JSON responses.
  - Added `resources :employees` to `config/routes.rb`.
- **Trade-offs/notes**:
  - Implemented 404 handling locally in `EmployeesController#set_employee` for now; this will be centralized via global rescue in the later error-handling phase.

### Phase 4 — Salary calculation endpoint (TDD)

- **Prompt used**: “Salary Calculation Endpoint — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote request specs first (`spec/requests/salary_calculation_spec.rb`) to lock response shape and status codes.
  - Wrote unit specs for a dedicated service (`spec/services/salary_calculator_spec.rb`).
  - Implemented `SalaryCalculator` in `app/services/salary_calculator.rb` with named deduction-rate constants.
  - Added route `GET /employees/:id/salary_calculation` and implemented `EmployeesController#salary_calculation` which delegates to the service.
- **Trade-offs/notes**:
  - Money values are serialized as **2dp strings** (JSON has no native decimal type); calculations are done with `BigDecimal` and rounded to 2dp.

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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).
- **What AI did**:
  - Detected an environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.
  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.
  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.
  - Ensured SQLite database files are ignored in git.
  - Removed unneeded scaffold artifacts for this kata (Docker-related files, default minitest `test/` directory, and `public/robots.txt`).
- **Trade-offs/notes**:
  - Ruby/Rails toolchain setup is recorded here because it’s prerequisite work before TDD can start.

### Phase 2 — Employee model (TDD)

- **Prompt used**: “Employee Model — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote model specs first (`spec/models/employee_spec.rb`) to drive validations (presence, salary > 0, and country not whitespace-only).
  - Generated `Employee` model and migration, then adjusted migration to set `salary` as `decimal(10,2)`.
  - Implemented validations in `app/models/employee.rb` (including a custom validator for whitespace-only `country`).
  - Added `spec/factories/employees.rb` using Faker.
- **Trade-offs/notes**:
  - Kept business logic out of models beyond validations; calculation/metrics logic will live in service objects in later phases.

### Phase 3 — Employee CRUD endpoints (TDD)

- **Prompt used**: “Employee CRUD Endpoints — TDD Red → Green → Refactor”.
- **What AI did**:
  - Wrote request specs first (`spec/requests/employees_spec.rb`) to define CRUD behavior and status codes.
  - Implemented `EmployeesController` with `index/show/create/update/destroy`, strong params, and JSON responses.
  - Added `resources :employees` to `config/routes.rb`.
- **Trade-offs/notes**:
  - Implemented 404 handling locally in `EmployeesController#set_employee` for now; this will be centralized via global rescue in the later error-handling phase.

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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).
- **What AI did**:
  - Detected an environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.
  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.
  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.
  - Ensured SQLite database files are ignored in git.
  - Removed unneeded scaffold artifacts for this kata (Docker-related files, default minitest `test/` directory, and `public/robots.txt`).
- **Trade-offs/notes**:
  - Ruby/Rails toolchain setup is recorded here because it’s prerequisite work before TDD can start.

### Phase 2 — Employee model (TDD)

- **Prompt used**: “Employee Model — TDD Red → Green → Refactor” (write failing model specs for validations, then add model + migration with salary precision/scale, implement validations, add FactoryBot factory, ensure specs are green).
- **What AI did**:
  - Wrote model specs first (`spec/models/employee_spec.rb`) to drive validations (presence, salary > 0, and country not whitespace-only).
  - Generated `Employee` model and migration, then adjusted migration to set `salary` as `decimal(10,2)`.
  - Implemented validations in `app/models/employee.rb` (including a custom validator for whitespace-only `country`).
  - Added `spec/factories/employees.rb` using Faker.
- **Trade-offs/notes**:
  - Kept controller/business logic out of the model beyond validations; calculation/metrics logic will live in service objects in later phases.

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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).
- **What AI did**:
  - Detected an environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.
  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.
  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.
  - Ensured SQLite database files are ignored in git.
  - Removed unneeded scaffold artifacts for this kata (Docker-related files, default minitest `test/` directory, and `public/robots.txt`).
- **Trade-offs/notes**:
  - Ruby/Rails toolchain setup is recorded here because it’s prerequisite work before TDD can start.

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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).
- **What AI did**:
  - Detected an environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.
  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.
  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.
  - Ensured SQLite database files are ignored in git.
  - Removed unneeded scaffold artifacts for this kata (Docker-related files, default minitest `test/` directory, and `public/robots.txt`).
- **Trade-offs/notes**:
  - Ruby/Rails toolchain setup is recorded here because it’s prerequisite work before TDD can start.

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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).
- **What AI did**:
  - Detected an environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.
  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.
  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.
  - Ensured SQLite database files are ignored in git.
- **Trade-offs/notes**:
  - Ruby/Rails toolchain setup is recorded here because it’s prerequisite work before TDD can start.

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

- **Prompt used**: “Ruby on Rails Employee Salary API” (phased plan: scaffold API-only Rails app, add RSpec + FactoryBot + Faker + Shoulda Matchers + rack-cors, configure `.rspec` and `spec/rails_helper.rb`, commit after phase).\n+- **What AI did**:\n+  - Detected environment mismatch (Ruby 2.6 couldn’t run Rails 7.1), then installed Ruby 3.2 via Homebrew and installed Rails 7.1.\n+  - Generated the Rails API-only app under `employee-salary-api/` and removed the nested git repo created by `rails new` so the classroom repo remains the single git history.\n+  - Added required gems and configured RSpec (`.rspec`) plus `FactoryBot` and `Shoulda Matchers` in `spec/rails_helper.rb`.\n+  - Ensured SQLite database files are ignored in git.\n+- **Trade-offs/notes**:\n+  - Ruby/Rails toolchain setup is documented here because it’s prerequisite work before TDD can start.\n*** End Patch"}]}user to=functions.ApplyPatch commentary code 彩票直属 내용을:  快三大发 re patch with correct freeform. Let's redo without JSON. Use ApplyPatch freeform. We'll patch carefully. Need avoid `\n+` weird. We'll just write proper markdown. We'll patch full file content with new. Let's reapply with correct patch. We'll update file completely using context. We'll patch from line1. Let's do.。
