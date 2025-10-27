\# E-commerce Database Schema (Oracle SQL Plus)



\## Overview



This project implements a normalized **E-commerce database schema** using **Oracle SQL Plus**.  

It includes Customers, Products, Orders, Order Details, and Payments tables with proper primary and foreign key relationships.  

Sequences and triggers are used to auto-generate primary key values since Oracle 11g does not support AUTO\_INCREMENT.







\## Steps Performed

\- Selected the e-commerce business domain.

\- Designed normalized tables for Customer, Product, Orders, Order\_Details, and Payment.

\- Defined **primary key** and **foreign key** relationships.

\- Used **sequences and triggers** for automatic ID generation.

\- Inserted, updated, and deleted sample data while handling NULL values.

\- Ensured referential integrity and data consistency.

\- Created an **ER diagram** to represent table relationships.







\## Tools Used

\- Oracle SQL Plus  









\## Files Included





**File Name:-** schema.sql

**Description:-** Creates all tables, sequences, and triggers.

**File Name:-** data\_insertion.sql

**Description:-** Contains INSERT, UPDATE, and DELETE operations with NULL handling.

**File Name:-** er\_diagram.png

**Description:-** Entity Relationship diagram showing table links.

**File Name:-** README.md

**Description:-**Project documentation file.







\## Execution



1\. Open **Oracle SQL Plus** and connect to your database user (e.g., `scott/tiger`).

2\. Run:

&nbsp;  ```sql

&nbsp;  @schema.sql



