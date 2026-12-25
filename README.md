# NGO Donation Tracking System (MySQL)

A MySQL database and SQL analysis project to track NGO donations, project funding and expenses.

## Database Design
5 related tables: `ngos`, `donors`, `projects`, `donations`, `expenses`
- Primary and foreign keys, CHECK constraints and indexes
- ER diagram: see `screenshots/er_diagram.png`

## Analysis Queries (12)
- Total donations per NGO and top 5 donors
- Monthly donation trend
- Funds raised vs budget (funding gap) per project
- Projects where expenses exceed budget
- Repeat donors and donations by payment mode
- Window functions: donor ranking (RANK) and running total
- Reusable view: `project_funding_summary` (funds raised, spent, balance)

## How to Run
1. Install MySQL 8 and MySQL Workbench
2. Open `ngo_donation_tracking.sql` and run it
3. The script creates the database, tables, sample data and all queries

## Tools
MySQL, SQL

## Author
Gayatri Patil - [LinkedIn](https://linkedin.com/in/gayatri-patil07)
