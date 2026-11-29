# Facility Asset Management | SQL Database Design

An academic relational database project for organizing facility equipment in a computerized maintenance management system (CMMS). The schema separates manufacturers, product models, equipment categories, and individual assets, using a UniFormat-inspired category hierarchy.

## Technologies
MySQL, SQL, phpMyAdmin.

## Database schema

```mermaid
erDiagram
    CATEGORY o|--o{ CATEGORY : parent_of
    CATEGORY o|--o{ PRODUCT : classifies
    MANUFACTURER o|--o{ PRODUCT : manufactures
    PRODUCT o|--o{ ASSET : describes
    CATEGORY {
        int CategoryID PK
        int ParentID FK
        varchar Name
    }
    MANUFACTURER {
        int ManufacturerID PK
        varchar Name
    }
    PRODUCT {
        int ProductID PK
        varchar Name
        int CategoryID FK
        int ManufacturerID FK
        varchar ModelNum
    }
    ASSET {
        int AssetID PK
        varchar Name
        int ProductID FK
        varchar SerialNumber
    }
```

## How to run
Create and select a new, empty MySQL database in phpMyAdmin. Run the scripts in this order using the same database. The seed script is intended to run once, with default auto-increment settings; its foreign keys rely on insertion order.

| Script | Purpose |
|---|---|
| `01_create_tables.sql` | Original schema and constraints |
| `02_insert_data.sql` | Original seed records |
| `03_data_quality_checks.sql` | Portfolio extension: read-only duplicate and missing-value checks |
| `04_analysis_queries.sql` | Original join query plus portfolio reporting queries |

## Skills demonstrated
Relational schema design, primary and foreign keys, hierarchical classification, SQL joins, aggregation, and data quality assessment.

## Limitations
The original data contains inconsistent manufacturer names, repeated asset names and serial numbers, and missing values. The quality checks identify candidates for review rather than automatically merging records. The portfolio extensions have not been tested on a live MySQL server.

## AI-assisted development
ChatGPT was used as a development aid for SQL generation, database design guidance, troubleshooting, and preparation of the portfolio documentation and additional queries.

## Project background
Completed as an academic database design project, with additional data quality and reporting queries prepared for the portfolio.

