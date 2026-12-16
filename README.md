# RPA Sales Entry Automation

A demonstration reconstructing a Python RPA project developed during the author's engineering work in Ireland. The original initiative automated sales entry between a production system and a legacy financial application, beyond the author's regular engineering responsibilities.

All sample names and data are fictional. This repository contains a current reconstruction, not recovered historical source code. PostgreSQL is the database selected for this demonstration; the original database engine has not been confirmed.

## Stage 1 — Production database completed

- PostgreSQL database and `production` schema.
- Six related tables for job owners, customers, processes, jobs, items, and item processes.
- Sample data: 7 job owners, 5 customers, 4 processes, 10 jobs, and 518 item lines.
- Queries retrieving a job header, calculated total, items, and associated processes.

The scripts were executed manually in DBeaver against PostgreSQL 18.7. The operator confirmed the reference data counts, item counts, process association counts, and sample query results. These are manual checks, not automated integration tests.

## Files

```text
database/
  ddl.sql       # Database, schema, tables, and constraints
  seed.sql      # Fictional sample data
  queries.sql   # Sample job extraction queries
  README.md     # Execution instructions and expected counts
```

Follow the [database setup instructions](database/README.md) to reproduce this stage.

## Next stages

1. Connect Python to PostgreSQL and implement job confirmation.
2. Implement a processing queue and a simulated legacy application.
3. Automate the legacy interface with mouse and keyboard input.
4. Record the demonstration and document its results.

The historical robot ran on a dedicated workstation. The PostgreSQL Python integration and RPA execution are not implemented in this stage. No time-saving percentage has been validated.
