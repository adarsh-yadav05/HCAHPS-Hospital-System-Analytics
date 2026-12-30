// ============================================================================
// POWER QUERY (M) ETL SCRIPT — HCAHPS STAR SCHEMA
// Create a Text parameter in Power BI named: DataFolderPath
// Example value: C:\Users\adars\OneDrive\Documents\css\hcahps-powerbi-analysis\data
// ============================================================================

// --- Query 1: hcahps_states ---
let
    Source = Csv.Document(File.Contents(DataFolderPath & "\hcahps_states.csv"), [Delimiter=",", Columns=4, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"State_Code", type text},
        {"State_Name", type text},
        {"Region", type text},
        {"Regional_Quality_Index", type number}
    })
in
    Typed

// --- Query 2: hcahps_measures ---
let
    Source = Csv.Document(File.Contents(DataFolderPath & "\hcahps_measures.csv"), [Delimiter=",", Columns=6, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"Measure_ID", type text},
        {"Measure_Name", type text},
        {"Measure_Description", type text},
        {"Domain", type text},
        {"National_Benchmark_Pct", type number},
        {"Sort_Order", Int64.Type}
    })
in
    Typed

// --- Query 3: hospitals ---
let
    Source = Csv.Document(File.Contents(DataFolderPath & "\hospitals.csv"), [Delimiter=",", Columns=11, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"Facility_ID", type text},
        {"Hospital_Name", type text},
        {"City", type text},
        {"State_Code", type text},
        {"Region", type text},
        {"Hospital_Type", type text},
        {"Ownership", type text},
        {"Emergency_Services", type text},
        {"Bed_Count", Int64.Type},
        {"Size_Tier", type text},
        {"NABH_Overall_Star_Rating", Int64.Type}
    })
in
    Typed

// --- Query 4: hcahps_responses ---
let
    Source = Csv.Document(File.Contents(DataFolderPath & "\hcahps_responses.csv"), [Delimiter=",", Columns=17, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"Response_ID", type text},
        {"Facility_ID", type text},
        {"Measure_ID", type text},
        {"Reporting_Quarter", type text},
        {"Year", Int64.Type},
        {"Quarter_Num", Int64.Type},
        {"Start_Date", type date},
        {"End_Date", type date},
        {"Top_Box_Pct", type number},
        {"Middle_Box_Pct", type number},
        {"Bottom_Box_Pct", type number},
        {"Linear_Mean_Score", type number},
        {"National_Benchmark_Pct", type number},
        {"Benchmark_Variance_pp", type number},
        {"Star_Rating", Int64.Type},
        {"Completed_Surveys", Int64.Type},
        {"Response_Rate_Pct", type number}
    })
in
    Typed
