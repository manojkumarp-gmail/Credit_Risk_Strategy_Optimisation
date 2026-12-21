# Power BI Dashboard Requirements

## Data model
Facts: FactApplications (one row/application), FactLoans (one row/booked loan), FactRepayments (one row/installment), FactCollections (one row/case), FactBureau (one row/application), FactMacro (one row/month). Dimensions: DimCustomer and DimDate. Use single-direction relationships and avoid ambiguous filter paths. Application-to-loan is one-to-zero/one; loan-to-repayment and loan-to-collection are one-to-many.

## Page 1 – Executive overview
KPI cards: Applications, Approval Rate, Booked Loans, Disbursed Amount (₹ crore), Average Ticket, Observed 90+ DPD Rate. Charts: monthly applications/disbursements, approval by channel, portfolio mix by employment, current-vs-challenger scenario. Slicers: date, channel, employment, city tier.

## Page 2 – Credit risk segmentation
Bureau band default rate, FOIR band default rate, employment default rate, exposure and loan count by risk band, risk matrix (count, exposure, average model PD, observed default rate). Clearly label observed default as booked-loan-only.

## Page 3 – Portfolio monitoring
Disbursement vintage matrix, 30+/60+/90+ DPD buckets, repayment late rate by installment, delinquency exposure, and PSI/score distribution once monthly scored snapshots are added.

## Page 4 – Collections
Cases by bucket, recovery by strategy, case status, average recovery by bucket/strategy. Raw comparisons are descriptive, not causal; adjust for case severity and selection.

## Page 5 – Strategy simulator
What-if inputs: approval uplift, average ticket, yield, expected loss, funding cost, operating cost. Outputs: booked amount, gross yield, expected loss, funding cost, operating cost, contribution before capital. Label all inputs as assumptions, not forecasts.

## Starter DAX
```DAX
Applications = DISTINCTCOUNT(FactApplications[application_id])
Approved Applications = CALCULATE([Applications], FactApplications[application_status] = "Approved")
Approval Rate = DIVIDE([Approved Applications], [Applications])
Booked Loans = DISTINCTCOUNT(FactLoans[loan_id])
Disbursed Amount = SUM(FactLoans[disbursed_amount_inr])
Average Ticket = DIVIDE([Disbursed Amount], [Booked Loans])
Observed 90+ DPD Rate = AVERAGE(FactLoans[default_90dpd_flag])
Exposure (₹ Crore) = DIVIDE([Disbursed Amount], 10000000)
```

## Governance
Define numerator/denominator, population and observation window for every KPI. Do not mix application and loan denominators or model PD with observed default. Reconcile measures to SQL, display refresh timestamp and data-quality checks, mask direct identifiers and apply RLS if customer-level details are exposed. Visible disclaimer: synthetic educational dataset; not for lending decisions.
