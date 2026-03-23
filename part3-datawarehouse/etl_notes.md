## ETL Decisions

### Decision 1 — Date Format Standardization

Problem: The raw date column contained highly inconsistent formats, including DD/MM/YYYY (e.g., 29/08/2023), DD-MM-YYYY (e.g., 12-12-2023), and ISO standard YYYY-MM-DD (e.g., 2023-02-05). This inconsistency prevents direct casting to a SQL DATE type and hinders time-series analysis.

Resolution: I implemented a multi-format parsing logic that attempts to match each string against a list of known patterns. Once parsed into a uniform datetime object, the dates were converted into a YYYY-MM-DD string format for the database and used to generate a numeric date_id (e.g., 20230829) to serve as a high-performance surrogate key in the dim_date table.

### Decision 2 — Product Category Normalization

Problem: The category column suffered from inconsistent casing and pluralization issues. For example, the data contained "electronics" and "Electronics" as separate entries, as well as "Grocery" and "Groceries." In a warehouse, these would incorrectly appear as four distinct categories in reports.

Resolution: I applied a two-step normalization process: first, converting all category strings to lowercase to handle casing discrepancies; and second, using a mapping dictionary to consolidate synonyms (mapping "grocery" to "groceries"). This ensures that all revenue for a specific department is correctly aggregated under a single, clean dimension member.

### Decision 3 — Missing Store Location Recovery

Problem: The store_city column contained NULL values (approximately 6% of the dataset). However, the store_name (e.g., "Chennai Anna") was always present. Without resolving this, any analytical queries grouped by city would result in an "Unknown" or "NULL" bucket, leading to incomplete geographical insights.

Resolution: I performed a lookup-based imputation. By analyzing the rows where store_city was populated, I built a mapping of store_name to its corresponding store_city. I then used this map to fill the missing city values during the transformation phase, ensuring 100% data integrity for the dim_store dimension before it was loaded into the warehouse.