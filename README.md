# Healthcare | HCAHPS Survey Analysis (Power BI)

An end-to-end **Healthcare Data Analytics** project built for **Microsoft Power BI**, analyzing patient experience across **120 U.S. hospitals**, **10 official CMS HCAHPS measures**, and **6 reporting quarters (`2025-Q1` – `2026-Q2`)** covering **207,976 completed surveys**.

> **Note:** Open `HCAHPS_Survey_Analysis.pbip` directly in **Power BI Desktop** (click **Refresh** on first open) — or launch `report_preview/HCAHPS_Dashboard_Preview.html` in any browser for an instant offline interactive preview.

## Project Structure

| Path | Description |
| :--- | :--- |
| `HCAHPS_Survey_Analysis.pbip` | Native Power BI Project entry file (TMDL Semantic Model + 3-page Report). |
| `HCAHPS_Hospital_System_Dashboard.xlsx` | Interactive Excel Hospital System Report (5 tabs, linked slicers, 5 PivotCharts, heatmaps, 120-hospital directory). |
| `Hospital_System_Dashboard_Preview.pdf` / `Hospital_System_Scorecard_Preview.pdf` | Ready-to-share landscape PDF exports of the Hospital System Excel dashboard and scorecard. |
| `HCAHPS_Survey_Analysis.SemanticModel/` | Star-schema TMDL model, relationships, `DataFolderPath` parameter, and `_Measures` DAX table. |
| `HCAHPS_Survey_Analysis.Report/` | 3-page Power BI report (`Executive Overview`, `Measures & Domains`, `State & Hospital Benchmarks`). |
| `data/` | Clean star-schema CSV tables (`hospitals`, `hcahps_measures`, `hcahps_states`, `hcahps_responses`). |
| `dax/HCAHPS_Measures.dax` | Documented DAX measure library (17 measures across Core KPIs, Benchmarking, Time Intelligence, Formatting). |
| `power_query/load_star_schema.pq` | Parameterized Power Query (M) ETL script. |
| `theme/hcahps_healthcare_theme.json` | Custom Healthcare Power BI theme (Clinical Navy, Medical Teal, Sky Blue, Amber, Coral). |
| `report_preview/HCAHPS_Dashboard_Preview.html` | Zero-dependency interactive browser dashboard mirroring all 3 Power BI pages. |
| `generate_hcahps_data.py` | Reproducible Python generator for the synthetic CMS-aligned dataset. |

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
        int CMS_Overall_Star_Rating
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
| Active Hospitals | 120 (across 10 states, 4 regions) |
| Completed Surveys | 207,976 (unique hospital-quarters) |
| Measure Response Rows | 7,200 |
| Average Top-Box Score | **70.2%** |
| CMS National Benchmark | **69.4%** (**+0.8 pp** variance) |
| Average Bottom-Box Score | **8.5%** |
| Average Response Rate | **24.4%** |
| Avg CMS Hospital Star Rating | **3.18 / 5.0** |

## Key Analytical Findings

- **Upward Patient Experience Trend**: Overall Top-Box performance improved from **68.2% (`2025-Q1`)** to **71.9% (`2026-Q2`)**, a **+3.7 pp** gain over 6 quarters (with a typical winter dip in Q1).
- **Strongest Measures**: **Discharge Information (87.2%)**, **Doctor Communication (81.0%)**, and **Nurse Communication (80.0%)** consistently lead patient satisfaction.
- **Top Improvement Priorities**: **Care Transition (51.9%)**, **Hospital Quietness (60.1%, +0.1 pp vs benchmark)**, **Medicine Communication (63.0%)**, and **Staff Responsiveness (65.1%, +0.1 pp vs benchmark)**.
- **Ownership Gap**: **Voluntary non-profit hospitals (72.7%)** outperform **Proprietary / for-profit hospitals (64.9%)** by **+7.8 pp**, with Government hospitals around **68.6–68.7%**.
- **Regional Leaders**: **West (72.5%)** leads patient satisfaction, followed by **Northeast (69.7%)** and **South (69.7%)**, while **Midwest (68.7%)** trails.

## How to Open in Power BI Desktop

1. Open **Power BI Desktop**.
2. Go to **File → Open report → Browse reports**, change the file filter to **Power BI Project files (`*.pbip`)**, and select `HCAHPS_Survey_Analysis.pbip`.
3. If moving the folder to another machine, update the `DataFolderPath` parameter under **Transform data → Edit parameters** to point to the `data` folder.
4. Click **Refresh** to load the CSVs and evaluate all 17 DAX measures across all 3 report pages.
5. *(Optional)* Use **File → Save As** to export a compiled `.pbix` file.
