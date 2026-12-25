Laboratory Operations Performance Analysis

Healthcare Data Analytics Project Using PostgreSQL and Power BI

Project Overview

This project analyses synthetic laboratory specimen records to investigate turnaround time, specimen rejection patterns and operational delays.

The objective is to demonstrate how healthcare operational data can be analysed using SQL and transformed into actionable insights through Power BI.

Business Questions

The project investigates:

What is the average laboratory turnaround time?

Which test groups experience the longest turnaround times?

Which collection sites have the highest turnaround times?

What are the most common specimen rejection reasons?

Which collection site has the highest rejection rate?

How many specimens take more than six hours to verify?

Do urgent or routine specimens experience higher delay rates?

Which shifts contribute the most delayed specimens?

Tools Used

PostgreSQL

SQL

Power BI

DAX

Microsoft Excel

Dataset

The project uses 300 synthetic laboratory specimen records.

Key fields include specimen ID, collection site, test group, shift, priority, received timestamp, verified timestamp, final status and rejection reason.

No real patient data was used.

Key Findings

Metric

Result

Total specimens

300

Verified specimens

268

Rejected specimens

21

Pending specimens

11

Rejection rate

7.00%

Average TAT

162.18 minutes

Delayed specimens

35

Delay rate

13.06%

Important Insights

Microbiology recorded the highest average turnaround time at 402.85 minutes.

North Collection Centre recorded the highest rejection rate at 11.27%.

Haemolysed specimens were the most common rejection reason.

Routine specimens had a higher delay rate (14.15%) than urgent specimens (8.93%).

Morning shift recorded the highest number of delayed specimens.

Project Structure

Laboratory_Operations_Analysis/
│
├── Dataset/
│   └── lab_specimens_practice.csv
│
├── SQL/
│   ├── 01_Data_Quality.sql
│   ├── 02_Turnaround_Time.sql
│   ├── 03_Specimen_Rejection.sql
│   └── 04_Delay_Analysis.sql
│
├── PowerBI/
│   └── Laboratory_Operations_Dashboard.pbix
│
├── Documentation/
│   └── Project_Report.pdf
│
└── README.md

Dashboard

The Power BI dashboard contains two pages:

Page 1: Laboratory Operations Performance

Laboratory KPIs

Average turnaround time by test group

Average turnaround time by collection site

Average turnaround time by shift

Specimen rejection analysis

Page 2: Turnaround Time and Delay Monitoring

Delayed specimens by test group

Delayed specimens by shift

Delay rate by priority

Priority-based performance table

Business Recommendations

Investigate prolonged Microbiology turnaround times.

Review specimen collection and handling practices at North Collection Centre.

Strengthen measures to prevent haemolysed specimens.

Monitor delays affecting urgent specimens.

Review workload distribution across laboratory shifts.

Limitations

This project uses synthetic data and its findings should not be interpreted as actual laboratory performance.

The six-hour delay threshold is used as an analytical benchmark for this project.

Author

Caleb Chukwuebuka Ugorji

Healthcare Data Analytics | Medical Laboratory Science | SQL | Power BI

GitHub: https://github.com/calebugorji
