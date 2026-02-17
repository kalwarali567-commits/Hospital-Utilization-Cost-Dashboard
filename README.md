# Hospital-Utilization-Cost-Dashboard
📌 Project Overview

This project analyzes hospital encounter-level healthcare data to evaluate patient utilization patterns, provider workload, cost drivers, payer coverage, and operational efficiency.

The goal is to transform raw healthcare datasets into actionable KPIs that hospital management can use to improve staffing decisions, control costs, and optimize resource allocation.

This project simulates real-world healthcare analytics work performed in hospital operations and revenue cycle teams.

🎯 Business Problem

Hospitals must continuously manage patient flow, provider workload, and financial efficiency. Healthcare leadership often needs answers to questions such as:

Which providers are handling the highest workload?

Which providers generate the highest costs?

Which conditions are driving the most hospital burden?

Which payers cover the largest share of claims?

Which patients are high utilizers of hospital services?

Are encounter durations (LOS) showing inefficiency signals?

This project answers these questions using SQL analysis and Power BI reporting.

🧠 Business Objectives

This project focuses on:

Measuring patient utilization and visit patterns

Segmenting patients into utilization groups (Low / Medium / High / Super Utilizer)

Evaluating provider workload and cost contribution

Identifying high-cost conditions and high-cost encounter types

Analyzing payer coverage vs patient out-of-pocket burden

Monitoring Length of Stay (LOS) to support operational efficiency insights

🗂️ Dataset & Schema

The dataset is structured as a relational healthcare database including:

patients → demographics and patient information

providers → provider details and utilization

encounters → visit-level timestamps, costs, payer coverage

conditions → diagnosis history linked to encounters

medications → prescriptions linked to encounters

procedures → procedures linked to encounters

claims → insurance claim fields (optional)

This schema reflects common hospital and EHR reporting datasets.

🛠️ Tools & Technologies

PostgreSQL (joins, CTEs, window functions, reporting views)

Power BI (dashboard reporting and visualization)

GitHub (project documentation and portfolio sharing)

📌 Key KPIs & Metrics Delivered
👥 Patient Demographics

Gender distribution

Age group distribution

Alive vs deceased population overview

📍 Patient Utilization

Total visits per patient

Average visits per patient

Utilization segmentation:

Low

Medium

High

Super Utilizer

🏥 Provider Workload & Performance

Total encounters handled per provider

Provider ranking by encounter volume

Provider ranking by total cost contribution

Average claim cost per provider

💰 Financial & Cost Analysis

Total claim cost by payer

Coverage percent by payer

Patient out-of-pocket cost estimation

High-cost patient identification

High-cost conditions analysis

⏱️ Operational Efficiency

Length of Stay (LOS) overall

LOS by encounter type

LOS by provider

🧾 SQL Views Created (Power BI Ready)

To support reporting and visualization, reusable SQL views were created such as:

vw_patient_demographics

vw_encounter_summary

vw_patient_utilization

vw_utilization_segments

vw_top_conditions

vw_condition_cost

vw_provider_performance

vw_payer_coverage

vw_los_by_encounter_type

These views allow dashboards to connect directly to clean reporting layers without rewriting queries.

📊 Power BI Dashboard

The Power BI dashboard provides interactive reporting on:

Patient demographics (Age + Gender)

Utilization segmentation breakdown

Provider encounter volume and cost contribution

Top diagnoses and cost-driving conditions

Payer cost vs coverage comparison

Length of stay trends by encounter type and provider

🧪 Data Quality & Validation Checks

Before analysis, the project includes validation queries such as:

Duplicate encounter ID detection

Missing patient links in encounters

Conditions/medications/procedures missing encounter references

Invalid encounter duration checks (stop time < start time)

Missing value checks for key demographic fields

These checks ensure analytics results are reliable and realistic.

📌 Example Business Insights Supported

This project enables insights such as:

Identification of high-utilization patient groups consuming the most hospital resources

Recognition of providers associated with unusually high average claim costs

Detection of conditions contributing the highest cost burden

Comparison of payer groups based on total spend and coverage rate

Encounter types with longer LOS, indicating potential workflow inefficiencies

📁 Repository Structure
📦 Hospital-Utilization-Cost-Analysis
│
├── 01_tables.sql                 # Table creation scripts (optional)
├── 02_views.sql                  # Final reporting views for BI dashboards
├── 03_analysis_queries.sql       # Analysis queries and insights
│
├── Dashboard_Report.pdf          # Exported dashboard report (optional)
├── dashboard_screenshot.png      # Dashboard preview image
│
└── README.md                     # Project documentation

🚀 How to Run the Project
Step 1: Load Dataset into PostgreSQL

Create tables and import healthcare datasets into PostgreSQL.

Step 2: Create Reporting Views

Run:

\i 02_views.sql

Step 3: Run Analysis Queries (Optional)

Run:

\i 03_analysis_queries.sql

Step 4: Open Power BI Dashboard

Open Hospital_Dashboard.pbix

Connect Power BI to PostgreSQL

Refresh data

Explore dashboard insights

📌 Why This Project Matters

This project demonstrates real healthcare analytics skills required for roles such as:

Healthcare Data Analyst

Clinical Data Analyst

Hospital Operations Analyst

Revenue Cycle Analyst

Health Informatics Analyst

It highlights the ability to work with healthcare relational data and convert it into business-focused operational and financial insights.

👤 Author

Muzammil Ali —Clinical Data Analyst | EHR & Healthcare Data (SQL | Power BI | Healthcare Analytics)
Focus: Hospital utilization, provider workload analytics, cost optimization, and operational efficiency reporting.
