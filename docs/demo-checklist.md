# Demo Checklist

## Startup

- Start backend (`bundle exec rails server`) on port 3000.
- Start frontend (`npm run dev`) on port 5173.
- Confirm 10,000 employees seeded (`bundle exec rails db:seed`).

## Employee management

- Show employee listing with pagination metadata.
- Search by name/email.
- Filter by country and job title.
- Create a new employee.
- Edit employee fields.
- Delete an employee.

## Salary insights

- Show country min/max/average/median and employee count.
- Show job-title salary metrics for selected country.
- Show top-paying job titles by country.

## Quality

- Run backend tests (`bundle exec rspec`).
- Run frontend tests (`npm test`).
