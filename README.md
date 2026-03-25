# Urban-cities-analytics-platform
Near real-time analytics platform transforming NYC 311 service requests into operational dashboards using Python, Airflow, Azure PostgreSQL, Terraform, and Power BI.


## Project Overview

The Urban Cities Analytics Platform is a modern data engineering project that transforms NYC 311 service request data into near real-time operational intelligence.

The platform enables stakeholders to monitor service volumes, backlog trends, and SLA compliance through automated pipelines and interactive dashboards.

This project is built using a scalable architecture combining Python, Apache Airflow, Azure services, PostgreSQL, and Power BI.


## Project Contents

This project is built using the Astronomer (Astro) Airflow framework and contains the following:

- dags: Contains all Airflow DAGs used for orchestrating data pipelines (API ingestion, validation, and loading).
- include: Additional files required for pipeline execution (schemas, configs, etc.).
- Dockerfile: Defines the Astro Runtime environment for running Airflow.
- requirements.txt: Python dependencies for the project (e.g., pandas, requests, etc.).
- packages.txt:OS-level dependencies (if required).
- plugins: Custom Airflow plugins (optional).
- airflow_settings.yaml: Local configuration for Airflow connections, variables, and pools.
- terraform: Infrastructure-as-Code for provisioning Azure resources.


## Objectives
- Build a scalable near real-time data pipeline for ingesting public service data
- Deliver operational dashboards for service monitoring and performance tracking
- Ensure data quality, consistency, and reliability across all layers
- Enable proactive decision-making through live insights and alerts


## Architecture

Pipeline Flow:

API → Azure Blob Storage → Azure Data Factory → PostgreSQL → Power BI

- Ingestion: Incremental data extraction from NYC 311 API
- Storage: Raw and processed data stored in Azure
- Transformation: Data cleaning, validation, and modeling
- Serving Layer: Curated datasets for analytics (Silver/Gold layers)
- Visualization: Interactive dashboards for stakeholders


## Running the Project Locally

This project uses Astronomer CLI to run Apache Airflow locally.

1️. Start Airflow
astro dev start

This will start the following Airflow components in Docker:

Postgres (metadata database)
Scheduler (task orchestration)
DAG Processor
API Server (Airflow UI)
Triggerer

2️. Access Airflow
Airflow UI: http://localhost:8080

3️. Stop Airflow
astro dev stop


## Troubleshooting & Common Errors

* Terraform Error (No configuration files): Occurred when running Terraform in the wrong directory. Fixed by navigating to the correct folder containing `.tf` files and re-running `terraform init` and `terraform apply`.
* Storage Account Name Conflict: Azure returned *StorageAccountAlreadyTaken* because names must be globally unique. Resolved by renaming the storage account using a unique lowercase name.
* Blob Not Found (404 Error): Pipeline failed because the expected Parquet file was missing in Blob Storage. Fixed by creating the file locally and uploading it manually to the correct container (`silver`).
* CSV to Parquet Format Issue: Data Factory expected Parquet format but source data was CSV. Resolved by converting the file using Pandas before uploading.
* Azure Data Factory Pipeline Failures: Errors caused by incorrect dataset configuration and file paths. Fixed by verifying linked services, dataset references, and ensuring correct container and file paths.


## Key Features
Near real-time data ingestion pipeline
Automated orchestration with retries and alerts
Data quality validation checks
Scalable cloud-based architecture
Operational dashboards showing:
Daily request volumes
Open vs Closed requests
Backlog ageing
SLA compliance


## Challenges Addressed
Handling high-volume API ingestion
Ensuring pipeline reliability and fault tolerance
Detecting data anomalies early
Delivering low-latency operational insights


## Outcomes
Improved visibility into service performance
Reduced reporting latency
Proactive backlog monitoring
Enhanced operational decision-making

## Future Improvements
Expand to multi-city datasets
Introduce streaming architecture (Kafka)
Implement anomaly detection
Enhance dashboard interactivity


## License
This project is licensed under the MIT License.