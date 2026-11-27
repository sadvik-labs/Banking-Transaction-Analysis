# Banking Transaction Analysis

## Project Overview

This project analyzes banking data using SQL to explore customers,
branches, accounts, transactions, and loans. It demonstrates how SQL can
be used to answer practical banking and transaction-related business
questions.

## Tools Used

-   MySQL
-   SQL

## Database Structure

The project uses five tables:

1.  `customers` --- customer details such as age, gender, city, and
    joining date.
2.  `branches` --- bank branch names and locations.
3.  `accounts` --- customer accounts, account types, balances, and
    branch relationships.
4.  `transactions` --- transaction dates, types, amounts, statuses, and
    payment modes.
5.  `loans` --- loan types, amounts, interest rates, and loan statuses.

## SQL Concepts Practiced

-   Database and table creation
-   Primary keys and foreign keys
-   Filtering, sorting, and aggregate functions
-   `GROUP BY` and `HAVING`
-   Joins and subqueries
-   Common Table Expressions (CTEs)
-   Window functions, including `ROW_NUMBER()`, `RANK()`,
    `DENSE_RANK()`, and `LAG()`
-   Transaction analysis and summary calculations

## Current Analysis Highlights

Based on the dataset used in this project: - Total transactions: 20 -
Total transaction amount: 216,500 - Average transaction amount: 10,825 -
Highest transaction amount: 30,000 - Lowest transaction amount: 2,000 -
Failed transactions: 3 (15% of all transactions)

## Repository Files

-   `Banking_Transaction_Analysis_lowercase.sql` --- SQL script
    containing the database setup, sample data, and analysis queries.
-   `README.md` --- project description and documentation.

## How to Use

1.  Open MySQL.
2.  Run the SQL script in a test database.
3.  Execute the analysis queries to explore the banking data.

**Note:** The script includes table creation and data insertion
statements. If you have already inserted the same records into the
database, avoid running the insert statements again because duplicate
primary-key errors may occur.

## Future Improvements

-   Monthly deposit and withdrawal trends
-   Branch-wise transaction analysis
-   Top customers by transaction amount
-   Customers without loans
-   Month-over-month transaction growth

## Author

Add your name here.
