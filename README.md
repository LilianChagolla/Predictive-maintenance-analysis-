## Predictive Maintenance Analysis

**Project Overview**

This project analyzes machine operating conditions to identify patterns associated with machine failures. The goal is to understand how data analysis can support maintenance planning in manufacturing environments.

The analysis uses the AI4I 2020 Predictive Maintenance Dataset and R programming.

**1) Ask – Business Task**

What machine operating conditions are associated with a higher risk of failure, and how can manufacturers use this information to improve maintenance planning?

The main stakeholders are maintenance teams, manufacturing engineers, and production managers.
 
**2) Prepare – Data Collection**

**Dataset:** AI4I 2020 Predictive Maintenance Dataset

**Source:** UCI Machine Learning Repository

**Link:** https://archive.ics.uci.edu/dataset/601/ai4i+2020+predictive+maintenance+dataset

The dataset contains 10,000 rows and 14 columns. Each row represents one machine operation, and each column describes a machine characteristic, operating condition, or failure indicator.The variables include product type, air temperature, process temperature, rotational speed, torque, tool wear, and machine failure. The dataset is organized in CSV format, which allows it to be imported and analyzed using RStudio.

**Data Quality Assessment (ROCCC)**

- **Reliable:** The dataset is available through the UCI Machine Learning Repository. However, it is synthetic, so it does not represent actual factory operations.
- **Original:** The dataset was created by researchers for predictive maintenance research and is distributed through the UCI Machine Learning Repository.
- **Comprehensive:** It contains 10,000 observations and 14 variables, providing information about machine conditions and failure indicators. However, it does not include all the factors that may affect failures in real manufacturing environments.
- **Current:** The dataset was published in 2020. It may not reflect current industrial equipment or manufacturing conditions.
- **Cited:** The dataset source is identified and linked in this project through the UCI Machine Learning Repository.

**Potential Bias and Limitations:** Since the dataset is synthetic, its patterns may not fully represent real manufacturing environments. The analysis should be validated using actual factory data before making operational decisions.

**3) Process – Data Cleaning**

The data was processed using RStudio.

The following steps were completed:

- Checked for missing values.
- Checked for duplicated records.
- Reviewed data types and column names.
- Renamed columns for easier analysis.
- Created a working copy of the original dataset.

**Results:**
The data validation process confirmed the following:

Missing values: 0.
Duplicate records: 0.
Original dataset: 10,000 rows and 14 columns.

**4) Analyze – Key Findings**

The analysis identified the following patterns:

- Machine failures: 339 out of 10,000 observations (3.39%) had a machine failure.
- Product type: Type L had the highest failure rate (3.92%).
- Tool wear: Machines with failures had an average tool wear of 143.78 minutes, compared with 106.69 minutes for machines without failures.
- Torque: Machines with failures had an average torque of 50.17 Nm, compared with 39.63 Nm for machines without failures.
- Rotational speed: Machines with failures had an average rotational speed of 1,496.49 RPM, compared with 1,540.26 RPM for machines without failures.

**Calculations**
**Machine Failure Rate**
The failure rate was calculated by dividing the number of machine failures by the total number of observations.

3.39% = (339 / 10,000) × 100

**Average Tool Wear**
The average tool wear was calculated separately for machines with and without failures.

- No failure: 106.69 minutes.
- Failure: 143.78 minutes.

**Average Torque**
The average torque was also compared between both groups.

- No failure: 39.63 Nm.
- Failure: 50.17 Nm.

NOTE: The R scripts used for these calculations are available in the project files.

**5) Share – Data Visualizations**

The following visualizations present the main findings of the analysis. Each chart helps explain how machine operating conditions are related to machine failures.

**5.1 Machine Failure Rate by Product Type**

<img width="862" height="512" alt="failure_rate_by_type png" src="https://github.com/user-attachments/assets/837df8a3-5de7-4124-8f49-bf1ce84c8655" />

This chart compares the percentage of machine failures for each product type (H, L, and M).

Key finding: Product Type L had the highest failure rate (3.92%), followed by Type M (2.77%) and Type H (2.09%).

Why does it matter? This result suggests that maintenance teams could review the operating conditions and maintenance records of machines producing Type L products to better understand the higher failure rate.

**5.2 Average Tool Wear by Machine Failure**

<img width="862" height="512" alt="average_tool_wear" src="https://github.com/user-attachments/assets/a0b63db0-a400-4fec-b523-8465bf5c3c2d" />

This chart compares the average tool wear of machines with and without failures.

Key finding: Machines with failures had an average tool wear of 143.78 minutes, compared with 106.69 minutes for machines without failures.

Why does it matter? Higher tool wear was associated with machine failures in this dataset. Monitoring tool wear could help maintenance teams plan inspections and reduce unexpected downtime.

**5.3 Average Torque by Machine Failure**

<img width="862" height="512" alt="average_torque" src="https://github.com/user-attachments/assets/9fecbf34-434a-44ba-ab72-204fb86ee9b9" />

This chart compares the average torque of machines with and without failures.

Key finding: Machines with failures had an average torque of 50.17 Nm, compared with 39.63 Nm for machines without failures.

Why does it matter? Monitoring torque levels could help identify unusual operating conditions and support maintenance decisions.


**6) Act – Recommendations**

Based on the findings, manufacturers could:

1. Monitor tool wear more closely and establish maintenance inspection intervals.
2. Monitor torque levels to identify unusual operating conditions.
3. Review maintenance records for Type L products to understand why they show a higher failure rate in this dataset.

These recommendations should be validated with real manufacturing data before implementation.

**Tools:**

R

RStudio

ggplot2

GitHub

Project Files

01_data_exploration.R – Initial data exploration.

02_data_cleaning.R – Data cleaning, validation, and analysis.

data/ – Dataset and visualizations.

**Project Limitations**

The AI4I 2020 dataset is synthetic. The analysis is exploratory and does not include a trained or validated predictive model. The findings should not be generalized directly to real manufacturing operations.


**Project Files**

[01_data_exploration.R](01_data_exploration.R) – Initial data exploration.

[02_data_cleaning.R](02_data_cleaning.R) – Data cleaning, validation, and analysis.
