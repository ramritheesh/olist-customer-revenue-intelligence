# Olist Customer & Revenue Intelligence

A **SQL (PostgreSQL) and Power BI / DAX** e-commerce business intelligence project analyzing the public Brazilian Olist dataset across revenue trends, customer retention cohorts, product categories, delivery performance, and customer review ratings.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL%20Analytics-4169E1?logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard%20%26%20DAX-F2C811?logo=powerbi&logoColor=black)
![Tests](https://img.shields.io/badge/Automated%20Tests-None-9CA3AF)

> **Scope Note:** This is a **pure SQL and Business Intelligence (Power BI)** analytics project. It does **not** train or evaluate machine learning models.

---

## Problem Statement

E-commerce teams need unified visibility across order payments, customer cohorts, product categories, and fulfillment logistics to understand why repeat purchases remain low and how delivery delays affect customer review ratings. This repository organizes PostgreSQL analytical queries alongside Power BI report screenshots covering executive revenue, delivery operations, category performance, and regional customer patterns.

---

## Dashboard Preview (Power BI Exported Pages)

### 1. Executive Sales & Customer Overview
![Executive Sales & Customer Overview](Screenshots/olist_report_page-0001.jpg)

### 2. Delivery & Operations Intelligence
![Delivery & Operations Intelligence](Screenshots/olist_report_page-0002.jpg)

### 3. Product Category Performance
![Product Category Performance](Screenshots/olist_report_page-0003.jpg)

### 4. Customer & Regional Intelligence
![Customer & Regional Intelligence](Screenshots/olist_report_page-0004.jpg)

---

## Repository Structure & SQL Inventory

```text
olist-customer-revenue-intelligence/
├── SQL/
│   ├── 01_data_preparation.sql        # Timestamp casting on olist_orders_dataset & zip null check
│   ├── 02_business_kpis.sql           # Revenue, customers, AOV, avg review, orders/customer, repeat rate
│   ├── 03_revenue_analysis.sql        # Monthly trend, top month, state revenue, category revenue
│   ├── 04_customer_intelligence.sql   # (Header: Delivery & Logistics) Avg delivery days, delay & state delays
│   ├── 05_operations_analysis.sql     # (Header: Customer Experience) Category & state review scores, delay impact
│   └── 06_retention_analysis.sql      # Cohort retention CTE querying consolidated 'orders' relation
├── Screenshots/
│   ├── olist_report_page-0001.jpg
│   ├── olist_report_page-0002.jpg
│   ├── olist_report_page-0003.jpg
│   └── olist_report_page-0004.jpg
└── README.md
```

### SQL File Notes (Verified Against Source)
- **`01_data_preparation.sql`–`05_operations_analysis.sql`:** Query standard Kaggle Olist PostgreSQL table names (`olist_orders_dataset`, `olist_customers_dataset`, `olist_order_payments_dataset`, `olist_order_reviews_dataset`, `olist_order_items_dataset`, `olist_products_dataset`, `product_category_name_translation`).
- **Filename vs. Content Mismatch:** `SQL/04_customer_intelligence.sql` contains the **Delivery & Logistics Analysis** queries (`avg_delivery_days`, `Delayed` vs `On Time`, regional delay > 50 orders), while `SQL/05_operations_analysis.sql` contains the **Customer Experience Analysis** queries (category review scores, delayed vs on-time review ratings, customers/reviews by state).
- **`SQL/06_retention_analysis.sql` Relation Prerequisite:** Queries `FROM orders` expecting `customer_unique_id`, `order_purchase_timestamp`, and `payment_value`, which must be created separately as a joined table or view because `01_data_preparation.sql` does not define `orders`.

---

## Author-Reported Power BI Summary Figures

The figures below are transcribed from the exported Power BI report screenshots in `Screenshots/`. Because neither the raw CSV files, PostgreSQL load scripts, SQL query outputs, nor the `.pbix` workbook are stored in this repository, **these metrics cannot be independently reproduced or audited from repository files alone**:

| Metric (Dashboard Export) | Reported Value |
|---|---|
| Total Revenue | `32.02M` |
| Total Orders | `99K` |
| Total Customers | `96K` |
| Average Order Value | `321.98` |
| Average Review Score | `4.09` |
| Average Delivery Time | `12.50 days` |
| Delivery Delay Rate | `7.87%` |
| On-Time Delivery Rate | `89%` |
| Repeat Customers | `3K` (`3.12%`) |
| Orders per Customer | `1.03` |
| Average Freight Cost / Order | `22.82` |

*(Note: `32.02M` revenue and `321.98` AOV differ from single-table `SUM(payment_value)` totals typically associated with the public Olist dataset, and `89%` On-Time + `7.87%` Delay do not sum to `100%`. Because raw CSVs, SQL execution outputs, and the `.pbix` workbook are not committed, these discrepancies cannot be independently resolved from the committed artifacts.)*

---

## Database Setup Requirements

This repository does **not** include schema DDL (`CREATE TABLE`) statements, CSV import commands, or `.pbix` source files. To run `SQL/01`–`SQL/05` locally in PostgreSQL:
1. Download the [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) from Kaggle.
2. Create PostgreSQL tables matching the Kaggle CSV filenames (`olist_orders_dataset`, `olist_customers_dataset`, `olist_order_payments_dataset`, `olist_order_reviews_dataset`, `olist_order_items_dataset`, `olist_products_dataset`, `product_category_name_translation`) and import the CSVs.
3. Execute `SQL/01_data_preparation.sql` through `SQL/05_operations_analysis.sql` in sequence.
4. Before running `SQL/06_retention_analysis.sql`, create an `orders` view/table joining `olist_orders_dataset`, `olist_customers_dataset`, and `olist_order_payments_dataset` (`customer_unique_id`, `order_id`, `order_purchase_timestamp::timestamp`, `payment_value`).

---

## Testing, CI & Limitations

- **Automated Tests & CI:** **None** (`0` automated tests; `.github/workflows/` absent).
- **Missing Reproducibility Artifacts:** Raw CSVs, PostgreSQL `CREATE TABLE` / `COPY` scripts, SQL execution logs, and the Power BI `.pbix` file are not included in Git.
- **SQL Naming & Undefined View:** `SQL/04` and `SQL/05` filenames are swapped relative to their SQL comment headers, and `SQL/06_retention_analysis.sql` fails unless a custom `orders` table/view is created first.
- **License:** No `LICENSE` file is currently present in the repository.

---

## Author

**Ram Ritheesh**
- GitHub: [github.com/ramritheesh](https://github.com/ramritheesh)
