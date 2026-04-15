# COMP214 Term Project Pack (Oracle)

This folder contains a complete Oracle SQL deliverable pack aligned with the COMP214 rubric.

## Files

- `01_schema.sql`
  - Drops old objects safely (if they exist)
  - Creates tables, constraints, sequences, indexes, and triggers
- `02_seed_data.sql`
  - Populates lookup/reference tables (5+ records)
  - Populates data tables (10+ records)
  - Demonstrates sequence usage in inserts and updates
- `03_program_units.sql`
  - Creates standalone procedures and functions with exception handling and cursors
  - Creates a package with 2 procedures, 2 functions, global and private variables, `%TYPE`, and `%ROWTYPE`
- `04_demo_run.sql`
  - Runs sample calls for procedures, functions, triggers, and package APIs
  - Prints output and sample table data for screenshots/presentation

## Suggested execution order

Run in SQL*Plus / SQL Developer:

0. `@00_run_all.sql` (one command)

or run step by step:

1. `@01_schema.sql`
2. `@02_seed_data.sql`
3. `@03_program_units.sql`
4. `@04_demo_run.sql`

## Rubric mapping (quick check)

- Tables and constraints: Yes (9 tables)
- Sequences: Yes (multiple sequences)
- Indexes: Yes (3 non-PK search indexes)
- Triggers: Yes (6 triggers)
- Procedures: Yes (2 standalone, cursor + exception)
- Functions: Yes (2 standalone, exception)
- Package: Yes (2 procedures + 2 functions + global/private constructs + `%TYPE`/`%ROWTYPE`)
- Sample execution scripts: Yes (`04_demo_run.sql`)
