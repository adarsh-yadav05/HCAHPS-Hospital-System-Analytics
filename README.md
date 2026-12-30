# Healthcare | Indian Hospital System HCAHPS Survey Analysis (Excel & Power BI)

A **Healthcare Data Analytics** project analyzing patient experience across **120 Indian hospitals** (**10 states & 4 zones**: South, West, East, North), **10 core HCAHPS-framework measures benchmarked to NABH standards**, and **6 reporting quarters (`2025-Q1` – `2026-Q2`)** covering **207,710 completed surveys**.

## Repository Contents

| Path | Description |
| :--- | :--- |
| `HCAHPS_Hospital_System_Dashboard.xlsx` | Interactive Excel Hospital System Dashboard (`Executive_Dashboard`, `System_Scorecard`, `Facility_Directory`, `Survey_Data`, `Pivot_Engine`). |
| `Hospital_System_Dashboard_Preview.pdf` | Ready-to-view PDF preview of the Executive Dashboard. |
| `Hospital_System_Scorecard_Preview.pdf` | Ready-to-view PDF preview of the System Scorecard & NABH Benchmark Heatmaps. |
| `HCAHPS_Survey_Analysis.pbip` | Power BI Project entry file (TMDL Semantic Model + 3-page Report). |
| `HCAHPS_Survey_Analysis.SemanticModel/` | Star-schema TMDL model, relationships, `DataFolderPath` parameter, and 17 DAX measures (`_Measures.tmdl`). |
| `HCAHPS_Survey_Analysis.Report/` | 3-page Power BI report with embedded custom Healthcare theme. |
| `data/` | 4 core star-schema CSV tables (`hospitals.csv`, `hcahps_measures.csv`, `hcahps_states.csv`, `hcahps_responses.csv`). |

## Star Schema Data Model

```mermaid
erDiagram
    hcahps_states ||--o{ hospitals : "State_Code"
    hospitals ||--o{ hcahps_responses : "Facility_ID"
    hcahps_measures ||--o{ hcahps_responses : "Measure_ID"

    hcahps_states {
        string State_Code PK
        string State_Name
        string Region
        double Regional_Quality_Index
    }
    hospitals {
        string Facility_ID PK
        string Hospital_Name
        string City
        string State_Code FK
        string Region
        string Hospital_Type
        string Ownership
        string Emergency_Services
        int Bed_Count
        string Size_Tier
        int NABH_Overall_Star_Rating
    }
    hcahps_measures {
        string Measure_ID PK
        string Measure_Name
        string Measure_Description
        string Domain
        double National_Benchmark_Pct
        int Sort_Order
    }
    hcahps_responses {
        string Response_ID PK
        string Facility_ID FK
        string Measure_ID FK
        string Reporting_Quarter
        date Start_Date
        date End_Date
        double Top_Box_Pct
        double Middle_Box_Pct
        double Bottom_Box_Pct
        double Linear_Mean_Score
        double National_Benchmark_Pct
        double Benchmark_Variance_pp
        int Star_Rating
        int Completed_Surveys
        double Response_Rate_Pct
    }
```

## Headline KPIs (2025-Q1 – 2026-Q2)

| Metric | Value |
| :--- | :--- |
| Active Hospitals | 120 Indian hospitals (10 states, 4 zones) |
| Completed Surveys | 207,710 (7,200 measure rows) |
| Average Top-Box Score | **68.9%** |
| NABH National Benchmark | **69.4%** (**-0.5 pp** variance) |
| Average Bottom-Box Score | **9.2%** |
| Average Response Rate | **24.5%** |
| Avg NABH Hospital Star Rating | **2.92 / 5.0** |

## Key Findings

- **Upward Trend**: Overall Top-Box improved from **67.0% (`2025-Q1`)** to **70.5% (`2026-Q2`)** (**+3.5 pp**).
- **Strongest Measures**: **Discharge Information (85.9%)**, **Doctor Communication (79.5%)**, and **Nurse Communication (78.6%)**.
- **Top Improvement Priorities**: **Care Transition (50.6%)**, **Hospital Quietness (58.9%)**, **Medicine Communication (61.7%)**, and **Staff Responsiveness (64.0%)**.
- **Ownership Gap**: **Charitable Trust / Non-Profit (72.7%)** leads **Private Corporate (69.0%)**, **Government - Central (66.8%)**, and **Government - State (65.9%)**.
- **Zonal Leaders**: **South (72.4%)** > **West (70.8%)** > **East (66.5%)** > **North (65.4%)**.
- **Size Tier Effect**: **Small (<150 beds, 70.5%)** outperforms **Medium (150-399 beds, 68.8%)** and **Large (400+ beds, 67.3%)**.

## How to Open

- **Excel Dashboard**: Open `HCAHPS_Hospital_System_Dashboard.xlsx` in Microsoft Excel and use the 4 interactive slicers (`India Zone`, `Hospital Type`, `Ownership`, `Quarter`) to filter KPIs and charts.
- **Power BI Project**: Open `HCAHPS_Survey_Analysis.pbip` in **Power BI Desktop** (`*.pbip`). If moving the folder to a different path, update the `DataFolderPath` parameter under **Transform data → Edit parameters** to point to the local `data/` folder, then click **Refresh**.
