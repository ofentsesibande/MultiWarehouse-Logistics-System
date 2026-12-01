### Systems Analyst Summary
## Phase 1: Sign-Off (Summary)

Project Name: Multi-Warehouse Inventory & Logistics Optimization System  
Analyst: Ofentse Sibande (Tshwane University of Technology)  
Key Problems Solved:
*   **Revenue Leakage & Process Bottlenecks:** Mitigated through a documented, dual-verification state-machine workflow for inter-warehouse transfers (FR-105/106).  
*   **Data Inconsistencies ("Phantom Inventory"):** Controlled via strict database-level transactional boundaries (ACID) to handle concurrent warehouse operations seamlessly (NFR-201).  
*   **Operational Inefficiencies:** Optimized using an automated, math-driven low-stock warning model (FR-107/108).  
*   **Access Management Rules (RBAC):** Defined explicit operational privileges dividing local Warehouse Staff transactions from globally scoped Logistics Manager administrative capabilities.  
*   **Platform & Workflow Integrity:** Executed within an isolated development feature branch (feat/phase1-requirements), mapped through a local-to-remote deployment workflow, and successfully integrated via a structured Pull Request into the central development branch (dev).  

## Phase 2: System Architecture & Data Modeling
*   **Objective:** Translate functional requirements into a 3rd Normal Form database blueprint.
*   **Design Decision:** Chose a Composite Primary Key configuration for the `Stock_Levels` bridge table using `(WarehouseID, ProductID)`. This avoids redundant rows and guarantees that a single warehouse cannot have duplicate rows for the same SKU, enforcing relational data integrity at the database engine layer.
*   **Risk Mitigated:** By designing an immutable `Inventory_Logs` table, any stock anomalies can be fully auditable by tracking the exact user, time, and quantity changed, addressing the corporate goal of avoiding "phantom inventory".

## Phase 3: Prototyping & Technical Implementation
* **Objective:** Translate 3NF structural concepts into standardized, executable SQL schema matrices.
* **Key Challenge Overcome:** Enforcing data constraints at the engine level rather than relying on application code. Implemented the `CHECK (Quantity >= 0)` constraint directly inside the `Stock_Levels` table definition. This strictly guarantees that software bugs cannot result in physically impossible negative stock balances, maintaining absolute ledger integrity.
* **Testing Mechanics:** Configured repeatable seeding metrics detailing contrasting stock levels (normal vs. low-stock thresholds) across three regional fulfillment centers (Johannesburg, Pretoria, Durban) to verify alert criteria and role-based querying models dynamically.

### Phase 3 Analyst Sign-Off & Summary
* **Database Schema Instantiation:** Transformed 3NF layouts into executable SQL DDL scripts (`database/schema.sql`) defining constraints, composite keys, and audit logging tables.
* **Engine-Level Integrity:** Applied explicit `CHECK` constraints to guarantee stock cannot drop below zero.
* **Audit Trail Strategy:** Built an immutable `Inventory_Logs` table capturing transaction types, timestamps, user IDs, and quantity shifts to eradicate phantom inventory.
* **Seeding Strategy:** Created `database/seed.sql` representing regional distribution hubs with contrasting stock levels to test dynamic automated reorder calculations.

## Phase 4: Verification & Portfolio Presentation
* **Objective:** Execute end-to-end validation of the database schema, business logic thresholds, and engine constraints, then package the repository as a complete Systems Analysis portfolio showcase.
* **Testing & Verification Execution:**
  * **Environment Strategy:** Executed the SQL DDL (`schema.sql`), mock data (`seed.sql`), and test suite (`verification_tests.sql`) using Python's built-in `sqlite3` engine to verify cross-platform portability without server overhead. Excluded local binary `.db` artifacts via `.gitignore` to keep the repository clean.
  * **FR-108 Verification (Automated Reorder Logic):** Confirmed that the dynamic threshold query accurately flags items at or below safe operating limits—specifically flagging `ELEC-PHN-IP15P` at *Gauteng Central Hub* (Current: `3` vs. Threshold: `22`) and `ELEC-LAP-MBP14` at *Tshwane North Depot* (Current: `0` vs. Threshold: `15`).
  * **FR-102 Verification (Global Aggregation):** Validated multi-warehouse `SUM()` and `GROUP BY` joins across the `Stock_Levels` bridge table, confirming accurate global inventory rollups for the Logistics Manager view.
  * **NFR-202 Verification (Engine-Level Data Integrity):** Intentionally attempted an invalid update (`Quantity = -5`) against `Stock_Levels`. Confirmed the database engine aborted the transaction with `IntegrityError: CHECK constraint failed: chk_non_negative_stock`, proving data integrity holds independently of application-layer code.
* **Git Governance & Release:**
  * Merged `feat/phase4-presentation` into `dev` via Pull Request with complete test documentation.
  * Packaged `README.md` with architectural summaries, formulas, and repository navigation.
  * Executed final release merge from `dev` into the protected `main` branch.

### Final Project Sign-Off
All four SDLC phases—Requirements Analysis, 3NF Architecture Modeling, SQL Implementation, and System Verification—are complete, tested, and documented. The system satisfies all functional and non-functional specifications defined in Phase 1.
