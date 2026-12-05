# Airbnb End-to-End Data Engineering Project

## 1. Project Overview

This project demonstrates the development of an end-to-end Data Engineering pipeline using **AWS S3, AWS IAM, Snowflake, dbt and Antigravity IDE**.

The project uses Airbnb datasets consisting of three primary entities: Bookings, Hosts, and Listings. 
It focuses on building a cloud-based data warehouse solution by ingesting raw data from AWS S3 into Snowflake and transforming it using dbt.

The pipeline follows the **Medallion Architecture (Bronze, Silver, and Gold)** to organize data into different layers of processing and transformation.

In the Gold layer, two analytical data models are developed:

- **One Big Table (OBT):** A consolidated, denormalized table combining information from multiple source entities.
- **Star Schema:** A dimensional modeling approach using fact and dimension tables for analytical querying.

The project also explores advanced Data Engineering concepts such as reusable macros, Jinja templating, metadata-driven pipelines, Slowly Changing Dimensions (SCD Type 2), dbt snapshots, and data quality testing.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| AWS S3 | Cloud storage for raw datasets |
| AWS IAM | Secure access management and permissions |
| Snowflake | Cloud-based data warehouse |
| dbt | Data transformation and modeling |
| SQL | Data manipulation and transformation |
| Jinja | Dynamic SQL generation and templating |
| Antigravity IDE | Development environment |
| GitHub | Version control and project management |

## 3. Dataset Description

The project uses three Airbnb datasets:

| Dataset | Description |
|---|---|
| Bookings | Contains booking-related information |
| Hosts | Contains host-related information |
| Listings | Contains property and listing details |

These datasets are ingested into Snowflake and transformed to create structured and analytics-ready data models.

## 4. End-to-End Data Pipeline Architecture

The project follows the below data flow:

**AWS S3 → AWS IAM → Snowflake → Raw Staging → dbt → Bronze → Silver → Gold → Analytical Models**

### Step 1: AWS S3 – Data Storage

- Created an AWS S3 bucket to store raw Airbnb datasets.
- Uploaded the Bookings, Hosts, and Listings files.
- Used S3 as the initial landing zone for the data ingestion process.
- Understood cloud object storage and bucket management.

### Step 2: AWS IAM – Secure Access Management

- Configured IAM permissions to establish secure access between AWS and Snowflake.
- Set up the required access configuration for Snowflake to retrieve data from the S3 bucket.
- Explored IAM roles and permissions for secure cloud resource access.
- Established the foundation for AWS-Snowflake integration.

### Step 3: Snowflake – Data Ingestion

Configured the Snowflake environment to ingest data from AWS S3.

Key implementation steps:

- Created databases and schemas in Snowflake.
- Configured file formats to define how incoming data files should be interpreted.
- Established the required AWS-Snowflake integration.
- Created an external stage to access files stored in S3.
- Used the `COPY INTO` command to load data from S3 into Snowflake tables.
- Created a raw staging area to store the ingested datasets.

**Concepts explored:**
- Database and Schema Creation
- File Format Configuration
- External Stages
- Storage Integration
- IAM Role-Based Access
- COPY INTO Command

### Step 4: dbt – Data Transformation

Integrated dbt with Snowflake to perform SQL-based transformations and build a modular data pipeline.

#### 4.1 Modular SQL Development

- Organized transformations into individual SQL models.
- Used dbt models to break complex transformations into smaller, manageable components.
- Used `ref()` to establish dependencies between models.
- Improved code reusability, readability, and maintainability.

#### 4.2 Materializations and Configuration Precedence

Explored different ways to configure dbt materializations:

- **Project-level:** Configured in `dbt_project.yml`.
- **Model-level:** Configured through model-specific properties.
- **Inline:** Configured directly within SQL models using `{{ config() }}`.

Understood how configuration precedence works and how more specific configurations override broader project-level settings.

#### 4.3 Sources and Data Lineage

- Defined source tables using YAML source configuration files.
- Used the `source()` function to reference raw Snowflake tables.
- Established dependencies between source tables and dbt models.
- Explored dbt's lineage graph to visualize data movement and transformation dependencies.

#### 4.4 Jinja Templating and Macros

Implemented Jinja templating and dbt macros to make SQL transformations dynamic and reusable.

- Created reusable macros for recurring SQL operations.
- Used parameters to make macros flexible and configurable.
- Reduced repetitive SQL code.
- Explored Jinja expressions and templating capabilities.
- Improved maintainability by centralizing commonly used transformation logic.

### Step 5: Medallion Architecture

Implemented the Bronze, Silver, and Gold layers using dbt.

#### Bronze Layer – Initial Data Layer

- Created the Bronze layer as the initial transformation layer.
- Maintained the structure of the ingested source datasets.
- Established the foundation for downstream transformations.

#### Silver Layer – Cleaned and Transformed Data

- Applied data cleaning and transformation logic.
- Standardized and structured the source datasets.
- Prepared the data for analytical modeling.
- Created refined models for downstream consumption.

#### Gold Layer – Business-Ready Data

The Gold layer contains two major analytical data models:

**A. One Big Table (OBT)**

- Combined Bookings, Hosts, and Listings into a consolidated table.
- Created a denormalized structure containing identifiers, descriptive attributes, and measurable fields.
- Reduced the need for repeated joins during analytical queries.
- Provided a unified data source for downstream analytical requirements.

**B. Star Schema**

- Implemented dimensional modeling using fact and dimension tables.
- Organized measurable business events into fact tables.
- Separated descriptive attributes into dimension tables.
- Explored deriving dimensional structures from the consolidated OBT.
- Understood how Star Schema supports analytical queries and reporting.

#### dbt Materializations – Ephemeral Models

Explored different dbt materialization strategies, including Ephemeral materialization.

- Understood how ephemeral models are used for intermediate transformations.
- Learned that ephemeral models do not create physical tables or views in Snowflake.
- Used the `ephemeral` materialization concept to understand how dbt incorporates intermediate model logic into downstream models as Common Table Expressions (CTEs).
- Explored how ephemeral models help organize reusable transformation logic without creating additional database objects.

### Step 6: Metadata-Driven Pipeline

Explored the concept of metadata-driven data pipelines and the role of metadata in managing data processing.

- Understood how metadata describes datasets, tables, columns, and processing requirements.
- Explored how a consolidated OBT can provide a common data foundation for downstream processing.
- Studied how metadata-based configurations can help control transformations and reduce hardcoding.
- Understood how metadata-driven approaches improve pipeline scalability, flexibility, and maintainability.

### Step 7: Slowly Changing Dimensions (SCD Type 2)

Explored and implemented Slowly Changing Dimensions Type 2 to maintain historical versions of dimensional records.

Key concepts:

- Preserving historical records when dimension attributes change.
- Creating new record versions instead of overwriting existing information.
- Tracking record validity using effective dates and expiration dates.
- Identifying current and historical records.
- Understanding the importance of historical data in analytical reporting.

**dbt Snapshots:**

Used dbt snapshots to explore historical data tracking and implement SCD Type 2 functionality.

This enables the warehouse to maintain a history of changes rather than retaining only the latest version of a record.

### Step 8: dbt Testing and Data Quality

Explored dbt's testing capabilities by implementing and executing a test case.

- Understood the importance of data quality validation.
- Executed a dbt test to validate transformed data.
- Explored how tests identify unexpected or invalid records.
- Understood the role of automated testing in maintaining data reliability.

### Step 9: GitHub – Version Control

Used GitHub for source code management and project version control.

- Maintained project files and dbt models.
- Tracked code changes.
- Managed project documentation.
- Used Git to maintain and manage the development workflow.

## 5. Key Data Engineering Concepts Learned

| Category | Concepts |
|---|---|
| AWS | S3 Bucket, IAM Roles, Permissions |
| Snowflake | Database, Schema, File Formats, Storage Integration, External Stage, COPY INTO |
| dbt | Models, Modular SQL, Materializations, Configuration Precedence, Sources, Lineage |
| Jinja | Templating, Reusable Macros, Dynamic SQL |
| Data Architecture | Medallion Architecture, Bronze, Silver, Gold |
| Data Modeling | One Big Table, Star Schema, Fact and Dimension Tables |
| Advanced Concepts | Metadata-Driven Pipelines, SCD Type 2, dbt Snapshots |
| Data Quality | dbt Testing |
| Version Control | Git and GitHub |

## 6. Project Objectives and Learning Outcomes

The primary objective of this project is to gain hands-on experience in developing an end-to-end cloud-based Data Engineering pipeline.

Through this implementation, the project demonstrates practical understanding of:

- Ingesting raw data from cloud storage into a data warehouse.
- Establishing secure AWS and Snowflake integration.
- Loading data using Snowflake stages and COPY INTO.
- Developing modular and reusable SQL transformations using dbt.
- Managing dependencies and data lineage.
- Implementing Bronze, Silver, and Gold data layers.
- Building denormalized and dimensional data models.
- Understanding metadata-driven pipeline architecture.
- Managing historical changes using SCD Type 2 and dbt snapshots.
- Validating data quality using dbt tests.

## 7. Conclusion

This project provided practical exposure to the core components of modern Data Engineering by integrating cloud storage, access management, data warehousing, transformation frameworks, and version control.

It helped establish an understanding of how raw datasets move through different stages of ingestion, transformation, and modeling before becoming structured and analytics-ready data.

By implementing both One Big Table and Star Schema approaches, along with exploring metadata-driven pipelines, historical data tracking, and data quality testing, the project demonstrates the fundamentals of building maintainable and scalable data warehouse solutions.

---

**Technologies:** AWS S3 | AWS IAM | Snowflake | dbt | SQL | Jinja | GitHub | Antigravity IDE

**Domain:** Data Engineering | Cloud Data Warehousing | Data Transformation | Data Modeling

<img width="1522" height="777" alt="Screenshot 2026-11-29 211415" src="https://github.com/user-attachments/assets/2e2a0726-4219-4941-967c-99d055db081e" />
<img width="1542" height="730" alt="Screenshot 2026-11-29 212730" src="https://github.com/user-attachments/assets/d7226e2f-006b-4c93-bb21-c5039dff37b4" />

