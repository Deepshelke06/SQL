#Section 1 - Database Operations------------------

CREATE DATABASE BankDB;

SHOW DATABASES;

USE BankDB;

CREATE DATABASE BankPractice;

DROP DATABASE BankPractice;

#Section 2 - CREATE TABLE----------------------

CREATE TABLE Customer(
customer_id INT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(100) UNIQUE,
city VARCHAR(100),
dob DATE);

CREATE TABLE Branches(
branch_id INT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
city VARCHAR(100) NOT NULL,
ifsc_code VARCHAR(100) UNIQUE);

CREATE TABLE Accounts(
account_id INT PRIMARY KEY,
account_type VARCHAR(30) NOT NULL,
balance DECIMAL(10,2) DEFAULT 0,
opening_date DATE NOT NULL,
customer_id INT,
branch_id INT,
FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);
 
 CREATE TABLE Transactions(
 transaction_id INT PRIMARY KEY,
 account_id int,
 transaction_type VARCHAR(20) NOT NULL,
 amount DECIMAL(10,2) NOT NULL,
 transaction_date DATE NOT NULL,
 FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
 );
 
 CREATE TABLE Loan(
 loan_id INT PRIMARY KEY,
 customer_id INT,
 loan_type VARCHAR(50) NOT NULL,
 loan_amount DECIMAL(10,2) NOT NULL,
 interest_rate DECIMAL(5,2) NOT NULL,
 FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
 );
 
 #Section 3 - ALTER TABLE-----------------
 #1.Add a gender column to Customers.
 ALTER TABLE Customer ADD gender VARCHAR(20);
 
 #2.Add an address column to Customers.
 ALTER TABLE customer ADD address VARCHAR(100);
 
 #3.Modify the phone column to VARCHAR(20).
 ALTER TABLE customer MODIFY phone VARCHAR(20);
 
 #4.Add account_status to Accounts with DEFAULT value 'Active'.
 ALTER TABLE Accounts ADD account_status VARCHAR(50) DEFAULT 'Active';
 
 #5. Add a nominee_name column to Accounts.
 ALTER TABLE Accounts ADD nominee_name VARCHAR(50);
 
 #6. Rename full_name to customer_name.
 ALTER TABLE Customer RENAME COLUMN full_name TO customer_name;
 
 #7.Modify the balance column to DECIMAL(15,2).
 ALTER TABLE Accounts MODIFY balance DECIMAL(15,2);
 
 #8. Drop the gender column from Customers.
 ALTER TABLE Customer DROP COLUMN gender;
 
 #9. Add a CHECK constraint to ensure account balance is non-negative.
 ALTER TABLE Accounts MODIFY balance DECIMAL(12,2) NOT NULL CHECK(balance >= 0);
 
 #10. Add a CHECK constraint to ensure loan amount is greater than zero.
 ALTER TABLE Loan MODIFY loan_amount DECIMAL(12,2) NOT NULL CHECK(loan_amount >0);
 

#Section 4 - DROP and TRUNCATE--------------------
#1.reate a table named Temporary_Accounts.
#2. Add three columns to it.
CREATE TABLE Temporary_Accounts (
 account_name VARCHAR(100) NOT NULL,
 account_id INT UNIQUE,
 phone VARCHAR(10) UNIQUE
 );
 
 #3. Truncate the table.
 TRUNCATE TABLE Temporary_Accounts;
 
 DESC Temporary_Accounts;
 
 #4. Drop the table.
 DROP TABLE Temporary_Accounts;
 
  DESC Temporary_Accounts;
  
  #5. Explain the difference between DROP and TRUNCATE.
  # Drop - in drop remove entire table including its structure and data
  # TRUNCATE - it remove entire data but keeps its structure 
  
  
  #Section 5 - Challenge Questions--------------------
  #1. Can one customer have multiple bank accounts?
  # yes one customer have mltiple bank account like savinf, current,diposite
  
  #2. Can multiple customers belong to the same branch?
  # yes multiple customer belong to same brance 
  
  #3. Why do we use foreign keys in banking databases?
  # we use foreigne key in banking because  to establish relationship between table
  
  #4. Can a table have multiple foreign keys?
  # yes we can use mltiple foreign keys in table for establish relation ship
  
  #5. What happens if you try to drop a parent table referenced by another table?
  # first we need to drop the dependent table  then we can drop the parent table
  
  #6. What is the difference between MODIFY and CHANGE in MySQL?
  #
  
  #7. Can we add a primary key after creating a table?
  # yes we can add primary key with thw help of alter table
  
  #8. What is the difference between UNIQUE and PRIMARY KEY?
  #unique - we can use multiple unique in one table 
  #cprimary key - we use only once in a table
  