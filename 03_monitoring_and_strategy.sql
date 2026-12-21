-- DPD bucket exposure
SELECT CASE WHEN max_dpd_12m=0 THEN 'Current' WHEN max_dpd_12m<30 THEN '1-29' WHEN max_dpd_12m<60 THEN '30-59' WHEN max_dpd_12m<90 THEN '60-89' ELSE '90+' END dpd_bucket,COUNT(*) loans,SUM(disbursed_amount_inr) exposure FROM cr.Loans GROUP BY CASE WHEN max_dpd_12m=0 THEN 'Current' WHEN max_dpd_12m<30 THEN '1-29' WHEN max_dpd_12m<60 THEN '30-59' WHEN max_dpd_12m<90 THEN '60-89' ELSE '90+' END;
-- Collections effectiveness (descriptive only; not causal)
SELECT bucket,strategy,COUNT(*) cases,SUM(amount_recovered_inr) recovered FROM cr.Collections GROUP BY bucket,strategy;
-- Decision reasons
SELECT decision_reason,COUNT(*) applications,SUM(CASE WHEN application_status='Approved' THEN 1 ELSE 0 END) approvals FROM cr.Applications GROUP BY decision_reason;
-- Rejected applicants have no observed repayment outcome. Do not label them non-defaults.