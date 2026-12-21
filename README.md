# 🚚 Urban Logistics & Delivery Intelligence Dashboard

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)

---

## 📌 Project Overview

This end-to-end Data Analytics project focuses on analyzing urban logistics and last-mile delivery performance in Pune, India.

The project covers data exploration, data cleaning, feature engineering, exploratory data analysis, advanced SQL analysis, and interactive Power BI dashboard development.

The primary objective is to identify delivery delays, traffic impact, delivery partner performance, geographical trends, and delivery costs.

---

## 🎯 Project Objectives

- Analyze overall delivery performance.
- Identify late and on-time deliveries.
- Analyze the impact of traffic on delivery time.
- Compare delivery partner performance.
- Identify high-demand delivery areas.
- Analyze delivery costs across different areas.
- Study the relationship between distance and delivery time.
- Develop an interactive Power BI dashboard.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| Excel | Initial Data Exploration |
| Python | Data Cleaning & EDA |
| Pandas | Data Manipulation |
| NumPy | Numerical Analysis |
| Matplotlib | Data Visualization |
| Seaborn | Statistical Visualization |
| MySQL | Advanced SQL Analysis |
| Power BI | Interactive Dashboard Development |

---

## 📊 Dataset Information

| Parameter | Details |
|-----------|---------|
| Domain | Urban Logistics |
| Location | Pune, India |
| Dataset Type | Simulated Dataset |
| Total Records | 1,000 |
| Original Columns | 10 |
| Derived Columns | 1 |
| Analysis Period | January – March 2026 |

---

## 🔄 Project Workflow

```mermaid
flowchart TD
    A[Raw Logistics Dataset] --> B[Excel - Data Exploration]
    B --> C[Python - Data Cleaning]
    C --> D[Feature Engineering]
    D --> E[Exploratory Data Analysis]
    E --> F[MySQL - Advanced Analysis]
    F --> G[Power BI - Dashboard]
    G --> H[Business Insights]
    H --> I[Recommendations]
```

---

## 📋 Dataset Description

| Column Name | Description |
|-------------|-------------|
| Order_ID | Unique order identifier |
| Order_Date | Date and time of order |
| Delivery_Area | Delivery location |
| Distance_KM | Delivery distance in kilometers |
| Traffic_Level | Traffic condition |
| Delivery_Partner | Assigned delivery partner |
| Expected_Time_Min | Expected delivery time |
| Actual_Delivery_Time_Min | Actual delivery time |
| Delivery_Cost_INR | Delivery cost in INR |
| Delivery_Status | Recorded delivery status |
| Delay_Min | Calculated delivery delay |

---

# 1. Excel – Initial Data Exploration

Excel was used to understand the structure and contents of the raw dataset.

### Tasks Performed

- Explored the dataset.
- Identified rows and columns.
- Examined numerical and categorical variables.
- Checked delivery areas and partners.
- Reviewed delivery time and cost.
- Identified the data requirements for further analysis.

---

# 2. Python – Data Cleaning & Preprocessing

Python was used to check data quality and prepare the dataset for analysis.

## Libraries Used

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
```

## Dataset Loading

```python
df = pd.read_csv("dataset.csv")
```

## Data Exploration

```python
df.head()
df.shape
df.info()
df.describe()
```

## Missing Value Detection

```python
df.isnull().sum()
```

## Duplicate Record Detection

```python
df.duplicated().sum()
```

## Data Quality Summary

| Data Quality Check | Result |
|--------------------|--------|
| Total Records | 1,000 |
| Missing Values | 0 |
| Duplicate Rows | 0 |
| Derived Columns | 1 |

The dataset contained no missing values or duplicate rows.

---

# 3. Feature Engineering

A new column named `Delay_Min` was created to calculate the difference between actual and expected delivery time.

```python
df['Delay_Min'] = (
    df['Actual_Delivery_Time_Min']
    - df['Expected_Time_Min']
)
```

### Delivery Classification

| Condition | Classification |
|-----------|----------------|
| Delay_Min > 0 | Late Delivery |
| Delay_Min <= 0 | On-Time / Early Delivery |

This calculated column was used to measure delivery delays and on-time performance.

---

# 4. Python – Exploratory Data Analysis (EDA)

## Analysis Performed

- Area-wise order distribution.
- Area-wise average delivery time.
- Traffic-wise delivery time.
- Delivery partner performance.
- Delivery status distribution.
- Area-wise delivery cost.
- Late delivery percentage.
- Average delay among late deliveries.
- Distance vs delivery time.
- Correlation analysis.

## Visualizations Used

- Bar Chart
- Pie Chart
- Histogram
- Scatter Plot
- Correlation Heatmap

## Key Analysis Results

### Area-wise Order Distribution

| Delivery Area | Total Orders |
|---------------|-------------:|
| Hinjewadi | 152 |
| Kharadi | 129 |
| Baner | 127 |
| Hadapsar | 125 |
| Kothrud | 119 |
| Wakad | 119 |
| Pimpri-Chinchwad | 115 |
| Viman Nagar | 114 |

**Insight:** Hinjewadi recorded the highest order volume.

### Traffic-wise Average Delivery Time

| Traffic Level | Average Time |
|---------------|-------------:|
| High | 61.96 min |
| Medium | 51.44 min |
| Low | 42.85 min |

**Insight:** High-traffic orders took approximately 19.11 minutes longer than low-traffic orders on average.

### Delivery Partner Performance

| Partner | Average Delivery Time |
|---------|----------------------:|
| Partner A | 52.98 min |
| Partner B | 54.54 min |
| Partner C | 48.60 min |
| Partner D | 53.78 min |
| Partner E | 52.34 min |

**Insight:** Partner C recorded the lowest average delivery time.

### Delivery Status Distribution

| Status | Orders |
|--------|-------:|
| Delayed | 674 |
| Delivered | 291 |
| Failed | 35 |

**Note:** Recorded delivery status and calculated delay are separate metrics.

---

# 5. MySQL – Advanced Data Analysis

The Python-analyzed dataset was imported into MySQL for structured and advanced data analysis.

**Database Name:** `Urban_Logistics`

**Table Name:** `urban_logistics_python_analyzed`

## SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- Aggregate Functions
- Subqueries
- CASE WHEN
- Window Functions
- Date Functions

## Basic Analysis

### Total Orders

```sql
SELECT COUNT(*) AS Total_Orders
FROM urban_logistics_python_analyzed;
```

### Late Deliveries

```sql
SELECT COUNT(*) AS Late_Deliveries
FROM urban_logistics_python_analyzed
WHERE Delay_Min > 0;
```

### On-Time Deliveries

```sql
SELECT COUNT(*) AS On_Time_Deliveries
FROM urban_logistics_python_analyzed
WHERE Delay_Min <= 0;
```

### Area-wise Total Orders

```sql
SELECT
    Delivery_Area,
    COUNT(*) AS Total_Orders
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Area
ORDER BY Total_Orders DESC;
```

### Traffic-wise Average Delivery Time

```sql
SELECT
    Traffic_Level,
    ROUND(AVG(Actual_Delivery_Time_Min), 2)
        AS Avg_Delivery_Time
FROM urban_logistics_python_analyzed
GROUP BY Traffic_Level
ORDER BY Avg_Delivery_Time DESC;
```

### Area-wise Average Delivery Cost

```sql
SELECT
    Delivery_Area,
    ROUND(AVG(Delivery_Cost_INR), 2)
        AS Avg_Delivery_Cost
FROM urban_logistics_python_analyzed
GROUP BY Delivery_Area
ORDER BY Avg_Delivery_Cost DESC;
```

---

## Advanced SQL Analysis

### Subqueries

- Above-average delivery cost orders.
- Above-average delivery time orders.
- Above-average distance orders.
- Area with the highest average delivery time.
- Partners slower than the overall average.
- Areas with more than 120 orders.
- Highest delivery cost in each area.
- Orders exceeding their partner's average delivery time.

### CASE WHEN

- On-time and late delivery classification.
- Delay categorization.
- Delivery cost categorization.
- Distance categorization.

### Window Functions

- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- LEAD()
- SUM() OVER()
- AVG() OVER()
- NTILE()
- FIRST_VALUE()
- LAST_VALUE()

### Date Functions

- YEAR()
- MONTH()
- MONTHNAME()
- DAYNAME()
- DAY()
- QUARTER()
- WEEK()
- DATEDIFF()
- DATE_FORMAT()
- STR_TO_DATE()

### Monthly Order Analysis

```sql
SELECT
    DATE_FORMAT(
        STR_TO_DATE(Order_Date, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m'
    ) AS Year_Month,
    COUNT(*) AS Total_Orders
FROM urban_logistics_python_analyzed
GROUP BY 1
ORDER BY 1;
```

| Month | Total Orders |
|-------|-------------:|
| January 2026 | 357 |
| February 2026 | 310 |
| March 2026 | 333 |

---

# 6. Power BI – Dashboard Development

An interactive Power BI dashboard was developed using the Python-analyzed dataset.

## Dashboard KPIs

| KPI | Value |
|-----|------:|
| Total Orders | 1,000 |
| Average Delivery Time | 52.43 min |
| Average Delivery Cost | ₹91.58 |
| Late Deliveries | 699 |
| On-Time Deliveries | 301 |
| Late Delivery Percentage | 69.9% |
| Average Delay (Late Deliveries) | 15.38 min |

## Dashboard Visualizations

| Visualization | Chart Type |
|---------------|------------|
| Area-wise Total Orders | Column Chart |
| Area-wise Average Delivery Time | Bar Chart |
| Traffic-wise Average Delivery Time | Column Chart |
| Delivery Status Distribution | Donut Chart |
| Partner-wise Average Delivery Time | Bar Chart |
| Distance vs Actual Delivery Time | Scatter Chart |
| Area-wise Average Delivery Cost | Column Chart |

## Interactive Slicers

- Delivery Area
- Traffic Level
- Delivery Partner
- Delivery Status

## Dashboard Design

- Dark navy theme.
- Cyan accent colors.
- Interactive KPI cards.
- Consistent chart formatting.
- Dedicated filter panel.
- Clear visual hierarchy.

---

# 7. Key Business Insights

### 1. Late Delivery Performance

69.9% of orders exceeded their expected delivery time.

### 2. Traffic Impact

High-traffic deliveries recorded an average delivery time of 61.96 minutes.

### 3. High-Demand Area

Hinjewadi recorded the highest order volume with 152 orders.

### 4. Area-wise Performance

- Baner: Highest average delivery time of 54.90 minutes.
- Viman Nagar: Lowest average delivery time of 48.11 minutes.

### 5. Partner Performance

Partner C recorded the lowest average delivery time of 48.60 minutes.

### 6. Delivery Cost

- Overall Average Cost: ₹91.58
- Highest Average Cost: Baner (₹96.27)
- Lowest Average Cost: Viman Nagar (₹86.00)

### 7. Correlation Analysis

| Variables | Correlation |
|-----------|------------:|
| Distance vs Expected Time | 0.97 |
| Distance vs Delivery Cost | 0.90 |
| Distance vs Actual Time | 0.76 |
| Expected Time vs Delivery Cost | 0.87 |
| Actual Time vs Delivery Cost | 0.76 |

Distance showed a strong positive relationship with delivery cost and expected delivery time.

---

# 8. Business Recommendations

- Optimize delivery routes in high-traffic areas.
- Improve expected delivery time estimation.
- Allocate delivery resources based on order demand.
- Monitor late deliveries regularly.
- Evaluate delivery partner performance.
- Investigate long-distance delivery costs.
- Use interactive dashboards for performance monitoring.

---

# 9. Challenges & Solutions

| Challenge | Solution |
|-----------|----------|
| Identifying delivery delays | Created Delay_Min column |
| Date stored as text | Used STR_TO_DATE() |
| Advanced SQL analysis | Used Subqueries and Window Functions |
| Incorrect KPI aggregation | Applied appropriate aggregation |
| KPI displaying 1K | Changed Display Units to None |
| Dashboard organization | Used consistent formatting and slicers |

---

# 10. Skills Demonstrated

- Data Exploration
- Data Cleaning
- Feature Engineering
- Exploratory Data Analysis
- Python Programming
- Advanced SQL
- Subqueries
- Window Functions
- Data Visualization
- Power BI Dashboard Development
- KPI Analysis
- Business Intelligence
- Business Insight Generation

---

# 11. Project Conclusion

This project demonstrates an end-to-end data analytics workflow using Excel, Python, MySQL, and Power BI.

The analysis identified significant delivery delays, traffic-related differences in delivery time, geographical performance variations, and strong relationships between delivery distance and cost.

The interactive Power BI dashboard provides a comprehensive view of delivery performance and supports data-driven operational decision-making.

---

## 👨‍💻 Author

**Tushar Manwatkar**

Aspiring Data Analyst

**Technical Skills:** Excel | Python | MySQL | Power BI | Data Analytics

---

⭐ If you found this project useful, consider giving it a star.
