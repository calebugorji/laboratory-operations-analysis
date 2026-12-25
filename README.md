# Laboratory Operations Performance Analysis

### Healthcare Data Analytics Project Using PostgreSQL, SQL and Power BI

## 1. Project Overview

This project analyses synthetic laboratory specimen records to investigate turnaround time, specimen rejection patterns and operational delays.

The objective is to demonstrate how healthcare operational data can be analysed using SQL and transformed into meaningful, actionable insights through Power BI.

By examining laboratory performance indicators, the project highlights potential operational bottlenecks and areas requiring further investigation.

## 2. Business Problem

Laboratories process different types of specimens across multiple collection sites and shifts. Monitoring turnaround time, rejection rates and verification delays is important for understanding operational performance.

This project explores laboratory operational data to identify performance patterns and highlight areas where operational improvements may be needed.

## 3. Project Objectives and Business Questions

The analysis addresses the following questions:

1. What is the average laboratory turnaround time?
2. Which test groups experience the longest turnaround times?
3. Which collection sites have the highest turnaround times?
4. What are the most common specimen rejection reasons?
5. Which collection site has the highest rejection rate?
6. How many specimens take more than six hours to verify?
7. Do urgent or routine specimens experience higher delay rates?
8. Which shifts record the highest number of delayed specimens?

## 4. Tools and Technologies

- **PostgreSQL:** Database management and querying.
- **SQL:** Data quality assessment, data analysis and business insights.
- **Power BI:** Interactive dashboard development and data visualization.
- **DAX:** Creation of analytical measures and KPIs.
- **Microsoft Excel:** Dataset inspection and preparation.

## 5. Dataset Description

The project uses 300 synthetic laboratory specimen records.

Key dataset fields include:

- Specimen ID
- Collection Site
- Test Group
- Shift
- Priority
- Received Timestamp
- Verified Timestamp
- Final Status
- Rejection Reason

**Data privacy:** No real patient records or personally identifiable patient information were used.

## 6. Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Specimens | 300 |
| Verified Specimens | 268 |
| Rejected Specimens | 21 |
| Pending Specimens | 11 |
| Rejection Rate | 7.00% |
| Average Turnaround Time | 162.18 minutes |
| Delayed Specimens | 35 |
| Delay Rate | 13.06% |

## 7. Key Findings and Insights

### Turnaround Time Analysis

- Overall average turnaround time was 162.18 minutes.
- Microbiology recorded the highest average turnaround time at 402.85 minutes.
- Clinical Chemistry recorded the lowest average turnaround time at 98.85 minutes.
- Main Laboratory recorded the highest average turnaround time among collection sites at 180.16 minutes.

### Specimen Rejection Analysis

- Overall specimen rejection rate was 7.00%.
- North Collection Centre recorded the highest rejection rate at 11.27%.
- Haemolysed specimens were the most common rejection reason.
- Haematology recorded the highest rejection count among test groups.

### Delay Analysis

- 35 verified specimens exceeded the six-hour analytical threshold.
- Overall delay rate was 13.06%.
- Routine specimens recorded a higher delay rate (14.15%) than urgent specimens (8.93%).
- Morning shift recorded the highest number of delayed specimens (13).

## 8. Power BI Dashboard

The interactive Power BI dashboard contains two pages.
### Page 1: Laboratory Operations Performance

![Laboratory Operations Performance Dashboard](Images/laboratory-performance.png)

### Page 2: Turnaround Time and Delay Monitoring

![Turnaround Time and Delay Monitoring Dashboard](Images/turnaround-time-delay.png)

### Page 1: Laboratory Operations Performance

This page provides an overview of laboratory operational performance through:

- Laboratory performance KPIs.
- Average turnaround time by test group.
- Average turnaround time by collection site.
- Average turnaround time by shift.
- Specimen rejection analysis.
- Rejection rate by collection site.

### Page 2: Turnaround Time and Delay Monitoring

This page focuses on specimen verification delays through:

- Delayed specimens by test group.
- Delayed specimens by shift.
- Delay rate by priority.
- Priority-based performance table.

## 9. Business Recommendations

Based on the findings, the following areas deserve further investigation:

1. **Microbiology turnaround time:** Investigate workflow stages and operational factors contributing to prolonged turnaround times.

2. **North Collection Centre:** Review specimen collection, handling and transportation practices to understand its higher rejection rate.

3. **Specimen quality:** Strengthen specimen collection and handling practices to reduce haemolysis and other preventable rejection causes.

4. **Urgent specimen monitoring:** Continue monitoring urgent specimen delays to ensure priority workflows remain effective.

5. **Shift workload distribution:** Investigate staffing levels, workload and operational processes across shifts, particularly the morning shift.

## 10. Project Structure

```text
laboratory-operations-analysis/
│
├── Dataset/
│   └── lab_specimens_practice.csv
│
├── SQL/
│   ├── Data_Quality.sql
│   ├── Turnaround_Time.sql
│   ├── Specimen_Rejection.sql
│   └── Delay_Analysis.sql
│
├── PowerBI/
│   └── LABORATORY OPERATIONS PERFORMANCE DASHBOARD.pbix
│
├── Documentation/
│   └── Project_Report.pdf
│
└── README.md
```

## 11. Project Limitations

- The project uses synthetic data and does not represent actual laboratory performance.
- The dataset contains only 300 records.
- The six-hour delay threshold is an analytical benchmark adopted for this project, not an established clinical service-level agreement.
- Observed patterns identify areas for investigation but do not establish the root causes of operational delays or specimen rejection.

## 12. Conclusion

This project demonstrates how SQL and Power BI can be applied to healthcare operational data to monitor laboratory performance, identify patterns and generate actionable business insights.

It also demonstrates the value of combining healthcare domain knowledge with data analytics to support operational decision-making.

## 13. Author

**Caleb Chukwuebuka Ugorji**

Healthcare Data Analytics | Medical Laboratory Science | SQL | Power BI

GitHub: `calebugorji`
