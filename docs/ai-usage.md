# AI Usage and TDD Workflow

## AI usage approach

AI was used intentionally to:
- scaffold repetitive wiring (UI/API types, boilerplate components)
- draft and evolve test cases before code changes
- refine documentation and architecture notes
- speed up implementation while preserving endpoint correctness

All generated output was reviewed and edited for domain fit and consistency.

## TDD-style incremental workflow

1. Expanded backend specs for new employee and metrics requirements.
2. Implemented minimal backend changes to satisfy new API expectations.
3. Added seed data files and batch seed script for 10k employees.
4. Built frontend shell and typed API client.
5. Added employee CRUD and insights views.
6. Added/extended frontend tests and final docs.

## Performance notes

- Deterministic random seed (`Random.new(42)`) for repeatable seed runs.
- Batch size of 1,000 for `insert_all` provides a good speed/memory balance locally.
