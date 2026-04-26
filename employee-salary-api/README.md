# Employee Salary API

Rails API backend for employee management and salary insights.

## Setup

```bash
cd employee-salary-api
bundle install
bundle exec rails db:create
bundle exec rails db:migrate
bundle exec rails db:seed
bundle exec rails server
```

## Test

```bash
bundle exec rspec
```

## API endpoints

- `GET /employees`
  - query params: `page`, `per_page`, `country`, `job_title`, `q`
- `GET /employees/:id`
- `POST /employees`
- `PUT /employees/:id`
- `DELETE /employees/:id`
- `GET /employees/:id/salary_calculation`
- `GET /salary_metrics/by_country?country=India`
- `GET /salary_metrics/by_job_title?country=India&job_title=Software%20Engineer`
- `GET /salary_metrics/top_job_titles?country=India&limit=5`

## Employee payload

```json
{
  "employee": {
    "full_name": "Ada Lovelace",
    "job_title": "Software Engineer",
    "country": "India",
    "department": "Engineering",
    "employment_type": "full_time",
    "email": "ada.lovelace@example.com",
    "hire_date": "2020-01-01",
    "salary": "120000.00"
  }
}
```

## Seed behavior

- Uses `db/seed_data/first_names.txt` and `db/seed_data/last_names.txt`.
- Inserts 10,000 employees by default in batches with `insert_all`.
- Override count with `EMPLOYEE_SEED_COUNT`, for example:

```bash
EMPLOYEE_SEED_COUNT=2000 bundle exec rails db:seed
```

## PostgreSQL environment variables

- `POSTGRES_HOST` (default: `localhost`)
- `POSTGRES_PORT` (default: `5432`)
- `POSTGRES_USER` (default: `postgres`)
- `POSTGRES_PASSWORD` (optional, but usually required)
- `POSTGRES_DB_DEVELOPMENT` (default: `employee_salary_development`)
- `POSTGRES_DB_TEST` (default: `employee_salary_test`)
- `POSTGRES_DB_PRODUCTION` (default: `employee_salary_production`)
