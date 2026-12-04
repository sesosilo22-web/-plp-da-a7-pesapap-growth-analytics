
# PesaPap Digital Payments Growth Analysis

## Project Summary

This project analyses synthetic digital-payment data for PesaPap,
a Kenyan digital-payments start-up.

The analysis covers customer acquisition, transaction performance,
KPI measurements, RFM segmentation, cohort retention and
an A/B onboarding experiment.

## Dataset Descriptions

| Table | Description | Primary Key | Foreign Key |
|---|---|---|---|
| users | Registered users | user_id | None |
| transactions | Payment transactions | txn_id | user_id |
| experiment | Experiment assignments and conversions | user_id | user_id |

The transactions.user_id references users.user_id.
The experiment.user_id references users.user_id.

## Project Structure

- generate_data.py
- users.csv (generated)
- transactions.csv (generated)
- experiment.csv (generated)
- requirements.txt
- .gitignore
- sql/queries.sql
- pesapap_analysis.ipynb
- reports/growth_memo.md

## How to Run

1. Install dependencies using pip install -r requirements.txt.
2. Run python generate_data.py.
3. Open pesapap_analysis.ipynb in Google Colab or Jupyter.
4. Upload the generated CSV files if required.
5. Run all notebook cells from beginning to end.
6. Review the analysis and results.

## Data Validation

The analysis identified 3,737 transactions
dated before the associated users' signup dates.

These transactions were excluded from cleaned
transaction-based customer analysis.

## Headline Recommendation

Evidence supports rolling out Group B because it has a statistically significant higher conversion rate.

## Key Results

- Registered users: 3,000
- Active users: 2,716
- Valid transactions: 8,263
- Total valid transaction value: 10,956,778.00
- Group A conversion: 10.46%
- Group B conversion: 13.81%
- Relative lift: 31.96%

## Important Note

This project uses synthetic data generated for educational
purposes. The results do not represent actual company performance.
