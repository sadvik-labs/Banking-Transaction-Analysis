/*
PROJECT: Banking Transaction Analysis
database: Banking_Analysis
DBMS: MySQL 8.0

Description:
A beginner-to-intermediate SQL project analysing customers, branches,
accounts, transactions and loans.

NOTE:
- Run this script on a fresh database, or run the create statements in
  your existing Banking_Analysis database.
- The insert statements are intended to be executed once. Running them
  again will cause duplicate primary-key errors.
*/

-- =========================================================
-- 1. database
-- =========================================================

create database if not exists Banking_Analysis;
use Banking_Analysis;

-- =========================================================
-- 2. table CREATION
-- =========================================================

create table if not exists customers (
    customer_id int primary key,
    customer_name varchar(100),
    age int,
    gender varchar(10),
    city varchar(50),
    joining_date date
);

create table if not exists branches (
    branch_id int primary key,
    branch_name varchar(50),
    city varchar(50)
);

create table if not exists accounts (
    account_id int primary key,
    customer_id int,
    branch_id int,
    account_type varchar(30),
    balance decimal(12,2),
    account_open_date date,
    foreign key (customer_id) references customers(customer_id),
    foreign key (branch_id) references branches(branch_id)
);

create table if not exists transactions (
    transaction_id int primary key,
    account_id int,
    transaction_date datetime,
    transaction_type varchar(30),
    amount decimal(12,2),
    status varchar(20),
    payment_mode varchar(30),
    foreign key (account_id) references accounts(account_id)
);

create table if not exists loans (
    loan_id int primary key,
    customer_id int,
    loan_type varchar(50),
    loan_amount decimal(12,2),
    interest_rate decimal(5,2),
    loan_status varchar(30),
    foreign key (customer_id) references customers(customer_id)
);

-- =========================================================
-- 3. DATA INSERTION
-- Execute these insert statements only once.
-- =========================================================

insert into branches values
(1, 'Hyderabad Main Branch', 'Hyderabad'),
(2, 'Bangalore Branch', 'Bangalore'),
(3, 'Chennai Branch', 'Chennai');

insert into customers values
(101, 'Rahul', 25, 'Male', 'Hyderabad', '2024-01-10'),
(102, 'Priya', 28, 'Female', 'Bangalore', '2023-05-15'),
(103, 'Arjun', 32, 'Male', 'Chennai', '2022-08-20'),
(104, 'Sneha', 24, 'Female', 'Hyderabad', '2024-03-12'),
(105, 'Kiran', 35, 'Male', 'Bangalore', '2021-11-05'),
(106, 'Ananya', 29, 'Female', 'Chennai', '2023-09-18'),
(107, 'Vikram', 40, 'Male', 'Hyderabad', '2020-06-25'),
(108, 'Divya', 27, 'Female', 'Bangalore', '2024-02-14'),
(109, 'Rohit', 31, 'Male', 'Chennai', '2022-12-01'),
(110, 'Meera', 26, 'Female', 'Hyderabad', '2023-07-09');

insert into accounts values
(1001, 101, 1, 'Savings', 50000, '2024-01-10'),
(1002, 102, 2, 'Current', 85000, '2023-05-15'),
(1003, 103, 3, 'Savings', 65000, '2022-08-20'),
(1004, 104, 1, 'Savings', 42000, '2024-03-12'),
(1005, 105, 2, 'Current', 120000, '2021-11-05'),
(1006, 106, 3, 'Savings', 75000, '2023-09-18'),
(1007, 107, 1, 'Current', 150000, '2020-06-25'),
(1008, 108, 2, 'Savings', 55000, '2024-02-14'),
(1009, 109, 3, 'Savings', 60000, '2022-12-01'),
(1010, 110, 1, 'Current', 95000, '2023-07-09');

insert into transactions values
(1, 1001, '2025-01-05 10:30:00', 'Deposit', 10000, 'Success', 'UPI'),
(2, 1001, '2025-01-08 11:00:00', 'Withdrawal', 3000, 'Success', 'ATM'),
(3, 1002, '2025-01-10 12:15:00', 'Deposit', 20000, 'Success', 'NEFT'),
(4, 1002, '2025-01-12 14:20:00', 'Transfer', 5000, 'Failed', 'UPI'),
(5, 1003, '2025-01-15 09:45:00', 'Deposit', 15000, 'Success', 'Cash'),
(6, 1003, '2025-02-02 13:30:00', 'Withdrawal', 4000, 'Success', 'ATM'),
(7, 1004, '2025-02-05 10:00:00', 'Deposit', 8000, 'Success', 'UPI'),
(8, 1004, '2025-02-09 16:00:00', 'Transfer', 2000, 'Success', 'NEFT'),
(9, 1005, '2025-02-12 11:30:00', 'Deposit', 25000, 'Success', 'NEFT'),
(10, 1005, '2025-02-18 15:00:00', 'Withdrawal', 7000, 'Success', 'ATM'),
(11, 1006, '2025-03-01 09:00:00', 'Deposit', 12000, 'Success', 'UPI'),
(12, 1006, '2025-03-05 12:00:00', 'Transfer', 3000, 'Failed', 'IMPS'),
(13, 1007, '2025-03-10 14:30:00', 'Deposit', 30000, 'Success', 'Cash'),
(14, 1007, '2025-03-15 10:15:00', 'Withdrawal', 10000, 'Success', 'ATM'),
(15, 1008, '2025-03-20 11:45:00', 'Deposit', 9000, 'Success', 'UPI'),
(16, 1008, '2025-04-02 13:00:00', 'Transfer', 2500, 'Success', 'NEFT'),
(17, 1009, '2025-04-05 10:30:00', 'Deposit', 18000, 'Success', 'NEFT'),
(18, 1009, '2025-04-10 16:30:00', 'Withdrawal', 5000, 'Failed', 'ATM'),
(19, 1010, '2025-04-15 09:30:00', 'Deposit', 22000, 'Success', 'UPI'),
(20, 1010, '2025-04-20 14:00:00', 'Withdrawal', 6000, 'Success', 'ATM');

insert into loans values
(501, 101, 'Home Loan', 2500000, 8.5, 'Active'),
(502, 102, 'Personal Loan', 300000, 11.5, 'Active'),
(503, 103, 'Car Loan', 600000, 9.0, 'Closed'),
(504, 105, 'Home Loan', 3500000, 8.2, 'Active'),
(505, 107, 'Personal Loan', 500000, 12.0, 'Pending');

-- =========================================================
-- 4. DATA VERIFICATION
-- =========================================================

select * from customers;
select * from branches;
select * from accounts;
select * from transactions;
select * from loans;

-- =========================================================
-- 5. DATA CLEANING and QUALITY CHECKS
-- =========================================================

-- Check null values in customers
select *
from customers
where customer_id is null
   or customer_name is null
   or age is null
   or city is null;

-- Check null values in accounts
select *
from accounts
where account_id is null
   or customer_id is null
   or balance is null;

-- Check null values in transactions
select *
from transactions
where transaction_id is null
   or account_id is null
   or amount is null
   or status is null;

-- Check duplicate transaction IDs
select transaction_id, count(*) as id_count
from transactions
group by transaction_id
having count(*) > 1;

-- Check invalid transaction amounts
select *
from transactions
where amount <= 0;

-- Check available transaction statuses and types
select distinct status from transactions;
select distinct transaction_type from transactions;

-- =========================================================
-- 6. BASIC SQL ANALYSIS
-- =========================================================

-- Total number of transactions
select count(*) as total_transactions
from transactions;

-- Total transaction amount
select sum(amount) as total_amount
from transactions;

-- Average transaction amount
select avg(amount) as average_amount
from transactions;

-- Highest transaction amount
select max(amount) as highest_transaction
from transactions;

-- Lowest transaction amount
select min(amount) as lowest_transaction
from transactions;

-- Number of transactions by type
select
    transaction_type,
    count(*) as total_transactions
from transactions
group by transaction_type;

-- Transaction amount by type
select
    transaction_type,
    sum(amount) as total_amount
from transactions
group by transaction_type;

-- Accounts with balance greater than 60000
select *
from accounts
where balance > 60000
order by balance desc;

-- Transaction types with more than five transactions
select
    transaction_type,
    count(*) as total_transactions
from transactions
group by transaction_type
having count(*) > 5;

-- =========================================================
-- 7. JOINS and SUBQUERIES
-- =========================================================

-- inner join: customers and their accounts
select
    c.customer_name,
    a.account_id,
    a.account_type,
    a.balance
from customers c
inner join accounts a
    on c.customer_id = a.customer_id;

-- left join: all customers and any associated loans
select
    c.customer_name,
    l.loan_type,
    l.loan_amount
from customers c
left join loans l
    on c.customer_id = l.customer_id;

-- Multiple JOINs: customers and their transactions
select
    c.customer_name,
    a.account_id,
    t.transaction_type,
    t.amount,
    t.status
from customers c
inner join accounts a
    on c.customer_id = a.customer_id
inner join transactions t
    on a.account_id = t.account_id;

-- Subquery: accounts with balances above the average balance
select *
from accounts
where balance > (
    select avg(balance)
    from accounts
);

-- =========================================================
-- 8. CTEs and WINDOW FUNCTIONS
-- =========================================================

-- CTE: accounts with balance greater than 60000
with high_balance as (
    select *
    from accounts
    where balance > 60000
)
select *
from high_balance;

-- row_number: number transactions by amount, highest first
select
    transaction_id,
    amount,
    row_number() over (
        order by amount desc
    ) as row_num
from transactions;

-- rank: tied amounts receive the same rank, with gaps
select
    transaction_id,
    amount,
    rank() over (
        order by amount desc
    ) as transaction_rank
from transactions;

-- dense_rank: tied amounts receive the same rank, without gaps
select
    transaction_id,
    amount,
    dense_rank() over (
        order by amount desc
    ) as transaction_rank
from transactions;

-- lag: show the previous transaction amount by date
select
    transaction_id,
    transaction_date,
    amount,
    lag(amount) over (
        order by transaction_date
    ) as previous_amount
from transactions;

-- =========================================================
-- 9. TRANSACTION FAILURE ANALYSIS
-- =========================================================

select
    count(*) as total_transactions,
    sum(
        case
            when status = 'Failed' then 1
            else 0
        end
    ) as failed_transactions,
    round(
        sum(case when status = 'Failed' then 1 else 0 end)
        * 100.0 / count(*),
        2
    ) as failure_percentage
from transactions;
