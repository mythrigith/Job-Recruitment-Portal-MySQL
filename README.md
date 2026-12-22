# Job Recruitment Portal – MySQL

## Overview
A relational database for managing companies, recruiters, candidates, job vacancies, applications, interviews and application status history.

## Features
- Seven related tables and 65 fictional seed records.
- 18 retrieval queries using joins, aggregation and subqueries.
- Six stored procedures and six triggers for validation and status tracking.
- Unique candidate/job and application/interview-round pairs.
- Terminal application statuses: Selected, Rejected and Withdrawn.

## Technology stack
MySQL Server and MySQL Command Line Client. No frontend, API or environment variables are required.

## ER diagram
![Entity relationship diagram](ER_Diagram.png)

## Setup and execution
1. Download the repository files.
2. Open MySQL Command Line Client and log in.
3. On a fresh MySQL instance without a database named `recruitment_portal`, run the following command, replacing the path with your actual file location:

```sql
SOURCE C:/path/to/recruitment_portal.sql;
```

The script creates the database, loads historical sample data before enabling triggers, runs retrieval queries, creates procedures and triggers, and demonstrates the workflow using a transaction and rollback. Do not run the setup again against an existing project database.

For additional tests, open `demo_tests.sql` and execute individual blocks. Some tests intentionally raise errors. Dates are relative to execution; job deadlines may expire later. The initial sample history table is empty because historical records are loaded before triggers are enabled.

## Documentation
`Job_Recruitment_Portal_Implementation.docx` contains the implementation and reported test results. Results are reconstructed, not captured terminal logs.

## Team Members and Contributions

**Mythri Sangars — Individual Project**

- Project planning and requirement analysis.
- Database design and ER diagram.
- Creation of seven relational database tables.
- Insertion and management of 65 sample records.
- Implementation of 18 SQL retrieval queries.
- Development of six stored procedures and six triggers.
- Testing and validation using MySQL Command Line Client.
- Project documentation and GitHub repository management.

The entire project was independently implemented and tested by Mythri Sangars.
