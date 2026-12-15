# Labs - Database Management Systems (CSC_51053)

Hands-on labs for the Database Management Systems course, built around a local
PostgreSQL 17 container. The workspace mixes SQL exercises, query optimization
measurements and a small Django/psycopg2 application.

## Layout

```
labs/
├── Dockerfile           # postgres:17 + bash + procps
├── compose.yaml         # local db service, port 127.0.0.1:5432
├── Makefile             # up, down, logs, shell, psql
├── SQL_WIKI.md          # practical PostgreSQL and psql reference
└── lab1_sql/            # SQL exercises (solutions in .sql files)
    ├── dump_gifts/      # gifts dataset exercises
    ├── govt/            # government database schema and queries
    └── small-gifts/     # small gifts table (gift.csv, gift.sql)
    lab2_query_optim/    # IMDB query optimization (plans, timings, doc.txt)
    lab3_application_programming/  # Django tutorial notes and psycopg2 script
```

`lab2_query_optim/imdb.sql` and `IMDB.zip` are multi-gigabyte local dataset
downloads and are intentionally ignored.

## Running PostgreSQL

```bash
make up      # docker compose up -d
make logs    # follow container logs
make psql    # open psql as POSTGRES_USER on POSTGRES_DB
make shell   # shell inside the db container
make down    # stop the stack
```

`compose.yaml` reads credentials from `.env` (POSTGRES_DB, POSTGRES_USER,
POSTGRES_PASSWORD). That file and `.nvim.lua` contain local connection details
and stay out of git.

## Lab contents

- **Lab 1 - SQL**: PostgreSQL and SQL exercises with runnable solutions in
  `dump_gifts/`, `govt/` and `small-gifts/`; `Lab1_SQL.pdf` is the handout.
- **Lab 2 - Query optimization**: IMDB schema, `imdb.sql` dataset,
  `queries.sql`, EXPLAIN plans and `doc.txt` with measured disk and timing
  results; `Lab2_Query_Optim.pdf` is the handout.
- **Lab 3 - Application programming**: Django tutorial notes and
  `psycatalog.py`, a psycopg2 script that reads `pg_catalog.pg_tables`.

`SQL_WIKI.md` is the shared reference for PostgreSQL commands, `psql`
meta-commands, schema design, constraints, indexes and maintenance.
