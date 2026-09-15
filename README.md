# Multi-Warehouse Inventory & Logistics Optimization System

Multi-Warehouse Inventory &amp; Logistics Optimization System

[![Systems Analysis](https://img.shields.io/badge/Role-Systems%20Analyst-blue)](#)
[![SDLC Phase](https://img.shields.io/badge/SDLC-Complete-brightgreen)](#)
[![Data Modeling](https://img.shields.io/badge/Database-3NF%20Normalized-orange)](#)

## Executive Summary
A local regional distribution business was suffering an estimated 15% leakage in gross revenue due to disjointed inventory processes across multiple physical warehouses. Core operational issues included phantom inventory listings, manual stock transfer tracking, stockouts during peak cycles, and a lack of data integrity. 

This project outlines the end-to-end Systems Development Life Cycle (SDLC) for a unified digital platform that provides real-time transactional visibility, enforces data integrity, and automates core inventory reordering workflows.

---

## System Architecture & Blueprints

### 1. High-Level Requirements & Boundaries
* **Role-Based Access Control (RBAC):** Distinct permissions separating local *Warehouse Staff* from global *Logistics Managers*.
* **Dual-Verification Transfer Workflow:** Multi-step state management (`In Transit` -> `Acknowledged`) for inter-warehouse transfers to eliminate phantom stock during transit.
* **Engine-Level Data Integrity:** Hard database-level `CHECK` constraints prohibiting negative inventory balances (`Quantity >= 0`).

### 2. Relational Database Model (3NF)
The relational database layer was normalized to **Third Normal Form (3NF)** to eliminate redundancy:
* **`Warehouses`**: Master table for physical storage hubs.
* **`Products`**: Master table for unique SKUs and safety thresholds.
* **`Stock_Levels`**: Composite primary key bridge table `(WarehouseID, ProductID)` tracking localized quantities.
* **`Users`**: RBAC system access control table.
* **`Inventory_Logs`**: Immutable audit ledger tracking all inventory transactions.

### 3. Business Logic Formula
The backend monitors low stock by evaluating items against a dynamic reorder threshold:
$$\text{Reorder Status} = \text{Current Stock} \le \text{Safety Stock} + (\text{Average Daily Usage} \times \text{Lead Time})$$

---

## Repository Structure
```text
├── docs/
│   ├── requirements.md        # Functional & Non-Functional Specifications
│   └── database_design.md     # 3NF ERD & Schema Design Documentation
├── database/
│   ├── schema.sql             # SQL DDL Scripts (Tables, Keys, Constraints)
│   ├── seed.sql               # Mock Data for Regional Distribution Hubs
│   └── verification_tests.sql # Verification Queries & Constraint Tests
├── JOURNAL.md                 # Systems Analyst Progress Log & Decisions
└── README.md                  # Project Overview