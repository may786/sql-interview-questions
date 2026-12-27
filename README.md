# SQL interview lab — 20 original exercises

A relational sample database for practicing SQL: company departments, staff, customers, products and orders. Uses Python's standard SQLite driver; no database setup or packages required.

## Run
```sh
python run.py
python run.py 13
python -m unittest discover -s tests -v
```
Read the exercise comments in solutions.sql, try solving them independently, then run the solution. schema.sql declares foreign keys, constraints and indexes; seed.sql contains fictional fixture data. Each exercise has an exact expected-result test. All monetary order amounts are integer minor units. The salary values are synthetic demonstration figures.

| Topic | Exercises |
| --- | --- |
| Filtering and joins | 1–3, 6–7 |
| Aggregates, HAVING and conditional sums | 4, 8–10, 16–18 |
| Correlated subqueries | 5, 11–12, 19 |
| Window functions | 13–15 |
| Recursive CTE | 20 |

The queries use SQLite syntax; date formatting and some aggregate conventions may differ in MySQL and PostgreSQL. AI-assisted original coding practice.

## Continuous integration

[![CI](https://github.com/may786/sql-interview-questions/actions/workflows/ci.yml/badge.svg)](https://github.com/may786/sql-interview-questions/actions/workflows/ci.yml)

The GitHub Actions workflow is configured for pushes, pull requests and manual runs. To reproduce the automated verification locally after satisfying the setup prerequisites:

```sh
python -m unittest discover -s tests -v
```

A configured workflow is not evidence that a run succeeded; check the Actions tab for the latest result. This repository is a portfolio demonstration, not a production deployment.
