# COMP214 Term Project Report

## Course Information

- Course Name: Advanced Database Concepts
- Course Code: COMP214
- Term: F2022
- Project Title: HTKSA Sports E-commerce Database System

## Group Members

- Member 1: [Full Name] - [Student ID]
- Member 2: [Full Name] - [Student ID]
- Member 3: [Full Name] - [Student ID]
- Member 4: [Full Name] - [Student ID]

## Problem Domain Description

HTKSA is a sports e-commerce platform that supports user accounts, product catalog browsing, ordering, reviews, and operational tracking.

This project models the full backend database layer in Oracle using advanced database concepts including:
- relational schema and constraints
- sequences and indexes
- triggers for automation and auditing
- standalone procedures and functions
- package-based PL/SQL APIs

Business goals:
- maintain data integrity for order and review operations
- support common e-commerce workflows
- provide auditable status changes and transactional calculations

## Interface Description (Front End)

The front end demonstrates the main user workflows:
- product browsing
- authentication flow
- cart and checkout flow
- profile and order context

Backend services are started from the project server folder and the frontend from the Vite app folder.

## ER Diagram

Use the ER diagram from:
- server/docs/comp214-oracle/ER_Diagram.md

Insert ER diagram image below (export diagram as PNG and paste it):

[Insert ER Diagram Screenshot Here]

## Oracle Database Objects Implemented

### Tables and Constraints

Implemented tables:
- ROLES_LKP
- PRODUCT_CATEGORIES
- ORDER_STATUS_LKP
- PAYMENT_METHODS_LKP
- APP_USERS
- PRODUCTS
- CUSTOMER_ORDERS
- ORDER_ITEMS
- PRODUCT_REVIEWS
- AUDIT_LOG

Constraints include:
- primary keys
- foreign keys
- unique constraints
- check constraints

### Sequences

Implemented sequences include:
- SEQ_ROLE
- SEQ_CATEGORY
- SEQ_STATUS
- SEQ_PAYMENT_METHOD
- SEQ_USER
- SEQ_PRODUCT
- SEQ_ORDER
- SEQ_ORDER_ITEM
- SEQ_REVIEW
- SEQ_AUDIT
- SEQ_SKU

### Indexes

Implemented indexes include:
- IDX_PRODUCTS_NAME
- IDX_ORDERS_USER_CREATED
- IDX_REVIEWS_PRODUCT_RATING

### Triggers

Implemented triggers include:
- TRG_APP_USERS_BI
- TRG_PRODUCTS_BI
- TRG_CUSTOMER_ORDERS_BI
- TRG_ORDER_ITEMS_BI
- TRG_ORDER_ITEMS_BU
- TRG_REVIEWS_BI
- TRG_ORDER_ITEMS_AIU
- TRG_ORDER_ITEMS_AD
- TRG_ORDERS_STATUS_AUDIT

### Procedures, Functions, and Package

Standalone procedures:
- PROC_APPLY_CATEGORY_DISCOUNT
- PROC_RESTOCK_LOW_INVENTORY

Standalone functions:
- FN_ORDER_TOTAL
- FN_AVERAGE_PRODUCT_RATING

Package:
- PKG_STORE_OPS
  - procedures: PLACE_SIMPLE_ORDER, SET_ORDER_STATUS
  - functions: GET_ORDER_TOTAL, GET_USER_TOTAL_SPEND

## Script Execution Order

Run in Oracle SQL Developer or SQL*Plus:
1. @server/docs/comp214-oracle/01_schema.sql
2. @server/docs/comp214-oracle/02_seed_data.sql
3. @server/docs/comp214-oracle/03_program_units.sql
4. @server/docs/comp214-oracle/04_demo_run.sql

Or one command:
- @server/docs/comp214-oracle/00_run_all.sql

## Screenshots of Execution (Required)

Add screenshots in the following order.

### A. Schema Creation Output

[Insert screenshot: tables, sequences, indexes, triggers created]

### B. Seed Data Output and Table Content

[Insert screenshot: lookup table inserts]

[Insert screenshot: data table inserts]

[Insert screenshot: APP_USERS content]

[Insert screenshot: PRODUCTS content]

[Insert screenshot: CUSTOMER_ORDERS content]

### C. Programming Units Execution

[Insert screenshot: procedure execution output]

[Insert screenshot: function execution output]

[Insert screenshot: package procedure/function execution output]

### D. Trigger and Audit Evidence

[Insert screenshot: status update execution]

[Insert screenshot: AUDIT_LOG rows showing trigger activity]

### E. Front End Execution Screens

[Insert screenshot: Home page]

[Insert screenshot: Product listing/detail page]

[Insert screenshot: Cart page]

[Insert screenshot: Checkout or Profile page]

## Summary

This project demonstrates practical use of Oracle relational design and PL/SQL programming units to support a real-world e-commerce domain. All required COMP214 database elements were implemented and tested with sample execution scripts and UI demonstration.

## Appendix (Optional)

- API routes tested
- additional SQL output logs
- team contribution breakdown
