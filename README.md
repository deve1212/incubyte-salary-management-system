# Salary Management Tool

End-to-end salary management software built for an HR manager persona, designed for organizations with 10,000 employees.

## Tech stack

- Backend: Ruby on Rails API + PostgreSQL (`employee-salary-api`)
- Frontend: React + Vite + TypeScript + MUI (`employee-salary-ui`)
- Testing: RSpec (backend), Vitest + Testing Library (frontend)

## Run locally

### 1) Backend

```bash
cd employee-salary-api
bundle install
bundle exec rails db:create
bundle exec rails db:migrate
bundle exec rails db:seed
bundle exec rails server
```

Backend runs on `http://localhost:3000`.

### 2) Frontend

```bash
cd employee-salary-ui
npm install
npm run dev
```

Frontend runs on `http://localhost:5173`.

## Test commands

```bash
cd employee-salary-api
bundle exec rspec
```

```bash
cd employee-salary-ui
npm test
```

## Key product capabilities

- Employee CRUD with richer HR fields: name, title, country, salary, department, employment type, email, hire date.
- List operations for 10k scale: pagination, search, and filters.
- Salary insights:
  - Country min, max, average, median, employee count
  - Country + job-title metrics
  - Top-paying job titles by country

## Assessment artifacts

- [Architecture and tradeoffs](docs/architecture.md)
- [AI usage + TDD workflow log](docs/ai-usage.md)
- [Demo checklist](docs/demo-checklist.md)
