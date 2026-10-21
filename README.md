# Healthcare Claims Analysis – SQL

## Project Overview

This project uses a fully synthetic healthcare claims dataset to practice core SQL concepts used in data analysis.

The goal was to gain hands-on exposure to querying structured data, filtering records, summarizing results, joining related tables, creating calculated fields, and answering basic business questions.

## Tools

- SQLite
- DB Browser for SQLite
- SQL

## Dataset

The project contains three related tables:

- `claims` — synthetic healthcare claim records
- `providers` — provider names, specialties, and regions
- `cpt_codes` — CPT codes, descriptions, and categories

The dataset is completely fictional and contains no real patient information or PHI.

## SQL Concepts Practiced

- `SELECT`
- `WHERE`
- `ORDER BY`
- `COUNT`
- `SUM`
- `AVG`
- `GROUP BY`
- `HAVING`
- `JOIN`
- Table aliases
- `CASE`
- Date calculations
- CTEs
- Subqueries
- Window functions

## Analysis Performed

The SQL queries examine questions such as:

- How many claims fall into each claim status?
- How much was billed and paid by payer?
- What are the most common denial reasons?
- How can claim records be connected to provider and CPT information?
- What is the outstanding balance on each claim?
- Which provider specialties take the longest to process?
- Which payers have the highest payment rates?
- Which claims were billed above the overall average?
- How do billed amounts rank within each payer?

## Files

- `healthcare_claims_analysis.sql` — completed SQL queries
- `healthcare_claims.db` — SQLite database
- `claims.csv` — synthetic claims data
- `providers.csv` — provider lookup table
- `cpt_codes.csv` — CPT lookup table

## What I Learned

This project gave me practical exposure to the structure of SQL queries and how SQL can be used to analyze healthcare claims data. I practiced moving from row-level filtering to grouped analysis, joins, calculated fields, CTEs, subqueries, and window functions.

## Disclaimer

This project is for learning and portfolio purposes only. All data is synthetic and does not contain real patient information.
