# Slide 1 - Title

COMP214 Term Project: HTKSA Sports E-commerce Database System

Course: Advanced Database Concepts (COMP214)

Term: F2022

Group Members:
- Member 1
- Member 2
- Member 3
- Member 4

Instructor: Zoran

---

# Slide 2 - Project Overview

Problem Domain:
- Sports e-commerce platform for products, orders, payments, and reviews.

Project Goal:
- Build a practical Oracle database backend with PL/SQL business logic.
- Connect database operations to a functional web interface demo.

Scope:
- User and product management
- Order placement and tracking
- Review and audit logging

---

# Slide 3 - Tech Stack and Architecture

Application Stack:
- Frontend: React (Vite)
- Backend: Node.js + Express
- App Runtime DB: MongoDB Atlas (existing app stack)
- Course Deliverable DB: Oracle SQL + PL/SQL (COMP214 focus)

Architecture Flow:
- Frontend -> Backend API -> Oracle database scripts and PL/SQL demo

Key Point:
- Oracle implementation is the graded database deliverable for COMP214.

---

# Slide 4 - Database Design (ER Summary)

Core Entities:
- APP_USERS
- PRODUCTS
- CUSTOMER_ORDERS
- ORDER_ITEMS
- PRODUCT_REVIEWS

Lookup Entities:
- ROLES_LKP
- PRODUCT_CATEGORIES
- ORDER_STATUS_LKP
- PAYMENT_METHODS_LKP

Audit Entity:
- AUDIT_LOG

Relationship Highlights:
- One user -> many orders
- One order -> many order items
- One product -> many reviews
- Lookup tables enforce controlled values

---

# Slide 5 - Rubric Coverage Summary

Tables and constraints:
- 9 tables with PK/FK/UNIQUE/CHECK constraints

Sequences:
- Multiple sequences used for generated IDs and SKU values

Indexes:
- 3 search-focused indexes

Triggers:
- Before/after triggers for ID generation, totals, and audit tracking

Procedures and functions:
- Standalone units with cursor usage and exception handling

Package:
- 2 procedures + 2 functions + global/private constructs + %TYPE/%ROWTYPE

---

# Slide 6 - DDL and Object Creation

Script used:
- server/docs/comp214-oracle/01_schema.sql

What it does:
- Drops old objects safely
- Creates tables, constraints, sequences, indexes
- Creates operational and audit triggers

Validation shown in demo:
- "Table created"
- "Sequence created"
- "Trigger compiled"

---

# Slide 7 - Seed Data and Business Sample Data

Script used:
- server/docs/comp214-oracle/02_seed_data.sql

Data population:
- 5+ records in each lookup table
- 10+ records in core data tables
- Meaningful domain data (sports products, users, orders, reviews)

Sequence demonstration:
- NEXTVAL used in insert
- Sequence used in update for SKU generation

---

# Slide 8 - Triggers Demonstration

Trigger examples:
- Auto-generate IDs for users/products/orders/reviews
- Auto-calculate ORDER_ITEMS line_total
- Maintain CUSTOMER_ORDERS order_total using item-level delta updates
- Status-change auditing in AUDIT_LOG

Business value:
- Ensures consistency and traceability without relying on frontend logic

---

# Slide 9 - Procedures and Functions

Standalone procedures:
- proc_apply_category_discount
- proc_restock_low_inventory

Standalone functions:
- fn_order_total
- fn_average_product_rating

Highlights:
- Cursor usage in procedures
- Exception handling via RAISE_APPLICATION_ERROR
- Reusable operational logic for backend workflows

---

# Slide 10 - Package Design

Package:
- pkg_store_ops

Included APIs:
- Procedures:
  - place_simple_order
  - set_order_status
- Functions:
  - get_order_total
  - get_user_total_spend

Advanced concepts used:
- Global variable/constant
- Private helper procedure
- %TYPE and %ROWTYPE attributes

---

# Slide 11 - Demo Execution Flow (Live)

Execution order in Oracle:
1. @server/docs/comp214-oracle/01_schema.sql
2. @server/docs/comp214-oracle/02_seed_data.sql
3. @server/docs/comp214-oracle/03_program_units.sql
4. @server/docs/comp214-oracle/04_demo_run.sql

One-command option:
- @server/docs/comp214-oracle/00_run_all.sql

Show output screenshots for:
- Procedure and function calls
- Package calls
- Trigger-generated audit rows

---

# Slide 12 - Frontend and Backend Demo

Frontend run:
- In htk-sa: npm.cmd run dev

Backend run:
- In server: npm.cmd run dev

Demo scenario:
- Browse products
- Show user/order context
- Map app flow to Oracle entities and business logic

Note:
- Frontend marks are based on functional presentation.

---

# Slide 13 - Conclusion and Future Improvements

What we delivered:
- Functional interface + database implementation aligned to COMP214 rubric
- Oracle scripts with advanced PL/SQL concepts
- Reproducible run scripts and demo outputs

Challenges solved:
- Trigger mutating-table issue resolved with delta-based trigger logic
- Runtime connectivity and port conflicts handled for demo readiness

Future improvements:
- Integrate Oracle calls directly into backend APIs
- Add analytics dashboards and reporting procedures
- Add automated test scripts for PL/SQL units

Thank you
Q and A

---

# Presenter Notes (Use During Demo)

Timing plan (10 to 12 minutes):
- Slides 1 to 3: 2 minutes
- Slides 4 to 7: 3 minutes
- Slides 8 to 11: 3 minutes
- Slide 12: 2 minutes
- Slide 13 + Q&A: 1 to 2 minutes

Backup talking points:
- Why Oracle for COMP214: required advanced database concepts
- Why MongoDB still exists: original app stack from web project
- Data integrity wins: constraints + triggers + package APIs
