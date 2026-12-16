# Database setup

Requirements: a running PostgreSQL server, DBeaver, and a PostgreSQL role with permission to create a database. Keep connection passwords outside SQL files and Git.

## Execution order

1. Open `ddl.sql` in DBeaver, connected to the maintenance database `postgres` with Auto-commit enabled. Run only block 1 to create `rpa_sales_entry`. Skip this block if the project database already exists. CREATE DATABASE cannot run inside an explicit transaction.
2. Connect the editor to `rpa_sales_entry`. Run blocks 2–8 individually to create the schema and six tables.
3. Open `seed.sql` using the same project database connection. Run blocks 1–6 in order, once, on empty tables. The seed is not safe to repeat: some inserts can duplicate names, while others fail on unique constraints. Do not repeat earlier blocks after a later block fails.
4. Open `queries.sql`. Run each query separately to retrieve the header and items for job `1001`. Change the job number in both queries to inspect another job.

`IF NOT EXISTS` in the DDL skips existing objects; it does not update or validate their definitions.

## Expected data

| Table | Rows |
| --- | ---: |
| job_owners | 7 |
| customers | 5 |
| processes | 4 |
| jobs | 10 |
| job_items | 518 |
| job_item_processes | 1463 |

Jobs `1001` through `1010` contain respectively 3, 8, 15, 25, 50, 75, 100, 12, 30, and 200 item lines. All items have Processes 1 and 4; selected items also have Processes 2 and 3.

Expected process association counts: Process 1 = 518, Process 2 = 257, Process 3 = 170, Process 4 = 518.

## Query behavior

Job `1001` returns one header row with a total of 340.50 and three item rows. Prices represent final unit prices; line totals are quantity multiplied by unit price. Job totals are calculated from the items rather than stored in the job header.

The queries use the fixed job number `1001` for demonstration. The Python integration will use a parameterized job number.
