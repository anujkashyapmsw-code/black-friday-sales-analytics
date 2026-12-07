# Black Friday Sales Analysis — Capstone Project

**Prepared by:** Anuj Kumar | **Registration ID:** 24CRD05373 | **Date:** December 2026

## Overview
This repository presents an end-to-end retail analytics pipeline for Black Friday sales data, spanning data validation and standardization in Python, relational storage in MySQL, exploratory data analysis and statistical hypothesis testing, interactive reporting in Power BI, and executive recommendations.

Across all validated records, the campaign generated **$5,580,588,264** in total revenue across **549,789** transactions, **5,891** unique customers, and **3,631** distinct products, with a mean order value of **$10,150.42** (SD: `$5,201.88`) and a median order value of **$8,980.00**.

## Repository Structure
- `01_Business_Note` — Project context, charter, and commercial framing.
- `02_Excel_Validation` — Source spreadsheet validation (`black_friday_validated.xlsx`, `550,093` raw rows).
- `03_SQL` — Relational schema and analytical views in MySQL (`black_friday_db.black_friday_data`, `customer_info`, `product_info`, `transaction_data`).
- `04_Python` — Data cleaning/loading scripts (`01_data_cleaning_and_load`), exploratory analysis & hypothesis testing (`02_eda_and_visualizations`), and generated charts (`01_purchase_distribution.png` through `07_boxplots_demographics.png`).
- `05_PowerBI` — Interactive Power BI report (`Black_Friday_Dashboard.pbix`), exported report (`Black_Friday_Dashboard.pdf`), and dashboard screenshots (`01 Executive Dashboard.png`, `02 Marketing Dashboard.jpg`).
- `Black Friday Sales Analysis Capstone Report.pdf` — Formal capstone report and consolidated project summary.

## Data Pipeline & Quality Assurance
- **Deduplication & Validity:** Removed **304** duplicate or invalid records from **550,093** raw rows to produce **549,789** validated transactions with zero null keys and zero non-positive purchase values (purchase range: **$14** to **$150,000**).
- **Standardization:** Normalized `Gender` values strictly to `M` and `F`, stripped whitespace from `Age` brackets (`0-17` through `55+`), and standardized `Stay_In_Current_City_Years` (`<1` mapped to `0`; values `0`, `1`, `2`, `3`, `4+`).
- **Imputation & Derived Features:** Imputed missing secondary and tertiary product categories (`Product_Category_2`, `Product_Category_3`) with `0`, indexed lookup fields (`User_ID`, `Product_ID`, `City_Category`) in MySQL, and computed customer metrics (`clv_index`, `category_breadth`, `city_loyalty_index`) and buyer segments.

## Key Performance & Segment Highlights
| Dimension / Metric | Scope / Segment | Key Value / Share | Takeaway |
| :--- | :--- | :--- | :--- |
| **Campaign Totals** | All validated transactions & buyers | **$5.58B** (`549,789` orders; `5,891` buyers) | High order volume (~`93.33` orders/buyer; `~$947K` avg. spend/buyer in reporting) across `3,631` products. |
| **Transaction Value** | Mean vs. Median purchase | **$10,150.42** / **$8,980.00** | Right-skewed distribution driven by higher-ticket primary purchases and a **68.96%** cross-sell rate. |
| **Gender Share** | Male (`M`) vs. Female (`F`) | **80.72%** (`~$4.50B`) vs. **19.28%** (`~$1.08B`) | Male shoppers account for the majority of revenue; female shoppers represent cross-merchandising upside. |
| **Age & Marital Profile** | `18-25` & `26-35`; Married vs. Single | `~$2.08B` (`18-25`) & `~$1.67B` (`26-35`); **56.5%** Married | Young adults drive major volume; married buyers lead total contribution with slightly wider category breadth. |
| **City & Category Leaders** | City Category `C`; Categories `1`, `8`, `5` | City `C` `~$2.96B–$3.0B` (`$10,437.26` avg.); Cats `1`, `8`, `5` | City `C` leads in total revenue and average order value; Category `1` leads revenue ahead of `8` and `5`. |

## Statistical Hypothesis Testing ($\alpha = 0.05$)
Evaluated in Python (`scipy.stats`):
1. **City A vs. City C Average Spend (Welch's $t$-test):** Significant ($t = -41.19$, $p < 0.0001$) — City C averages **$10,437.26** vs. **$9,752.42** in City A (`+$684.84` per purchase).
2. **Male vs. Female Average Spend (Welch's $t$-test):** Significant ($t = 21.47$, $p = 3.96 \times 10^{-102}$) — Male transactions average **$10,223.96** vs. **$9,853.72** for female transactions (`+$370.24`).
3. **Married vs. Single Category Breadth (Welch's $t$-test):** Significant ($t = 2.05$, $p = 0.0406$) — Married buyers span **16.94** distinct categories vs. **16.83** for single buyers.
4. **City Category vs. High-Value Status (Pearson's $\chi^2$ test):** Not significant ($\chi^2 = 5.55$, $df = 2$, $p = 0.0624$) — Top-25% spend share is comparable across cities.
5. **City Tenure vs. Total Spend (Spearman rank correlation):** Not significant ($\rho = -0.0159$, $p = 0.2213$) — Negligible correlation between residency duration and total spend.

## Power BI Dashboard (`Black_Friday_Dashboard.pbix`)
- **Retail Sales & Customer Insights (`01 Executive Dashboard.png`):** Displays Total Revenue (`$5.58bn`), Avg. Order Value (`10.15K`), Total Orders (`549.789K`), and Unique Buyers (`5,891`) with visuals for revenue by marital status (`$3.15bn` Married vs. `$2.43bn` Single), gender (`$4.50bn` / `80.72%` M vs. `$1.08bn` / `19.28%` F), age group (`18-25` at `$2.08bn`, `26-35` at `$1.67bn`), top product categories (`1` at `$2.03bn`, `8` at `$1.01bn`, `5` at `$1.00bn`), and city tier (`C` at `$2.96bn`, `A` at `$1.40bn`, `B` at `$1.23bn`), filtered by `Shopper Gender`, `City Tier`, `Age Group`, `Occupation`, and `City Tenure (Yrs)`.
- **Marketing & Customer Segmentation (`02 Marketing Dashboard.jpg`):** Highlights Avg. Spend / Buyer (`$947K`), Orders per Buyer (`93.33`), Cross-Sell Rate (`68.96%`), Unique Buyers (`5,891`), and Avg. Order Value (`10.15K`) alongside top occupations (`12` at `$0.91bn`, `11` at `$0.72bn`, `20` at `$0.35bn`), cross-sell category attachment, orders per buyer by age group, average spend per buyer by city tenure, and a `Top Hero Products` table (`P00154417` through `P00392746`).

## Strategic Recommendations
1. **Prioritize Inventory & Fulfillment:** Pre-allocate stock and logistics capacity for Categories `1`, `8`, and `5`, with priority routing to City Category `C`.
2. **Use Tiered Regional Promotions:** Offer premium bundles in City Category `C` and minimum-spend threshold incentives in Cities `A` and `B` to lift basket size while protecting margins.
3. **Target Core Cohorts & Female Cross-Merchandising:** Focus primary acquisition on `18–35` and male buyers while using cross-merchandising in categories like `5` and `8` to grow female engagement.
4. **Bundle Complementary Categories for Married Buyers:** Pair primary Category `1` purchases with complementary categories (such as `2`, `5`, and `8`) to leverage broader category engagement.
5. **Tie VIP Tiers to Spend & Frequency:** Base VIP perks and early-access offers on cumulative spend and order frequency rather than city tenure.
