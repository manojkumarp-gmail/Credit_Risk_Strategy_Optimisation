# Credit Risk Strategy Optimisation Project

Includes seven synthetic CSVs, SQL Server schema and queries, three Jupyter notebooks, Power BI dashboard requirements, project playbook and executive presentation.

## Quick start
Install: `pandas numpy scikit-learn matplotlib jupyter`. Start Jupyter from the `notebooks` folder or change each notebook's `DATA` path to `../data`. Run notebooks 01–03 in order. For SQL Server run `sql/01_create_schema.sql`, load the CSVs, then run scripts 02 and 03.

## Data
customers, applications, bureau_data, loans, repayments, collections, macro_indicators. All records are synthetic.

## Critical caveat
Default outcomes exist only for booked loans. Rejected applicants have no observed repayment outcome. Never classify rejected applicants as non-defaults or claim challenger performance without a defensible reject-inference design or controlled pilot. No model or policy here is approved for lending decisions.
