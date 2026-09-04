# 🛒 Olist Customer & Revenue Intelligence

An end-to-end e-commerce analytics project built using **PostgreSQL, SQL, Power BI, and DAX** to analyze customer behavior, revenue performance, product categories, regional trends, and delivery operations.

The project transforms raw transactional data into business-focused insights covering **revenue growth, customer retention, product performance, customer satisfaction, and logistics efficiency**.

---

## 📌 Project Overview

E-commerce businesses generate large volumes of data across customers, orders, products, sellers, payments, reviews, and logistics.

This project analyzes the **Olist Brazilian E-Commerce Public Dataset** to understand:

- Revenue and sales performance
- Customer purchasing behavior
- Customer retention and repeat purchases
- Product category performance
- Seller performance
- Delivery efficiency
- Customer satisfaction
- Regional business performance

The goal is to turn transactional data into **actionable insights that can support business and operational decisions**.

---

# 📊 Dashboard Preview

## 1. Executive Sales & Customer Overview

![Executive Sales & Customer Overview](Screenshots/olist_report_page-0001.jpg)

Provides an overview of:

- Revenue
- Orders
- Customers
- Average Order Value
- Customer reviews
- Monthly revenue trends
- Product category performance
- Payment methods
- Delivery performance

---

## 2. Delivery & Operations Intelligence

![Delivery & Operations Intelligence](Screenshots/olist_report_page-0002.jpg)

Analyzes:

- Delivery time
- Delivery delays
- On-time delivery
- Regional delivery performance
- Seller-state performance
- Impact of delivery delays on customer satisfaction

---

## 3. Product Category Performance

![Product Category Performance](Screenshots/olist_report_page-0003.jpg)

Analyzes:

- Revenue by category
- Customer satisfaction
- Category performance
- Revenue vs review score
- Growth opportunities
- Low-performing categories

---

## 4. Customer & Regional Intelligence

![Customer & Regional Intelligence](Screenshots/olist_report_page-0004.jpg)

Analyzes:

- Customer distribution
- Revenue by state
- Revenue per customer
- Repeat customers
- Regional customer satisfaction

---

# 🎯 Business Questions

The analysis focuses on answering the following business questions:

### Revenue & Sales

- How has revenue changed over time?
- Which product categories generate the most revenue?
- Which regions contribute the most revenue?
- What is the average order value?

### Customer Analytics

- How many customers make repeat purchases?
- What percentage of customers return?
- How does customer behavior vary across regions?
- Where are the biggest customer retention opportunities?

### Product Analytics

- Which categories generate high revenue?
- Which categories have weaker customer satisfaction?
- Which categories combine strong revenue with high ratings?
- Which categories represent potential growth opportunities?

### Operations & Logistics

- How frequently are orders delivered late?
- Which regions experience higher delivery delays?
- How do delayed deliveries affect customer reviews?
- Which operational areas require improvement?

---

# 📈 Key Business Metrics

| Metric | Value |
|---|---:|
| Total Revenue | 32.02M |
| Total Orders | 99K |
| Total Customers | 96K |
| Average Order Value | 321.98 |
| Average Review Score | 4.09 |
| Average Delivery Time | 12.50 days |
| Delivery Delay Rate | 7.87% |
| On-Time Delivery Rate | 89% |
| Repeat Customers | 3K |
| Repeat Customer Rate | 3.12% |
| Orders per Customer | 1.03 |
| Average Freight Cost / Order | 22.82 |

---

# 🔎 Key Insights

## 💰 Revenue Performance

- Revenue showed strong growth throughout 2017 and early 2018.
- November 2017 recorded the highest monthly revenue, coinciding with the seasonal Black Friday period.
- Health & Beauty, Watches & Gifts, and Bed Bath & Table were among the strongest revenue-generating categories.
- Revenue is concentrated across a relatively small number of high-performing regions.

---

## 👥 Customer Retention

One of the most important findings was the low repeat-purchase rate.

Only **3.12% of customers made repeat purchases**, indicating a significant opportunity to improve customer retention.

Potential actions include:

- Loyalty programs
- Personalized promotions
- Post-purchase engagement
- Targeted retention campaigns
- Personalized product recommendations

---

## 🚚 Delivery & Customer Experience

Delivery performance has a measurable relationship with customer satisfaction.

Key observations:

- Most orders were delivered on time.
- Delayed orders received lower customer ratings.
- Some regions consistently experienced higher delivery delays.
- Delivery performance improved over the analyzed period.

This indicates that improving logistics and fulfillment can contribute to a better customer experience.

---

## 🛍️ Product Category Performance

Several categories demonstrated strong revenue performance.

Health & Beauty and Sports & Leisure combined relatively strong revenue with high customer satisfaction.

Other categories such as:

- Bed Bath & Table
- Watches & Gifts
- Computers Accessories
- Furniture Decor

generated substantial revenue while showing opportunities to improve customer satisfaction.

---

## 🌎 Regional Performance

São Paulo was the strongest market in terms of both customer volume and revenue.

The analysis also shows that:

- Revenue is concentrated among a small number of states.
- Customer satisfaction is relatively stable across regions.
- Regional delivery performance varies significantly.

---

# 💡 Business Recommendations

## 1. Improve Customer Retention

The low repeat-purchase rate represents one of the largest growth opportunities.

**Recommended actions:**

- Introduce loyalty programs
- Create personalized campaigns
- Develop post-purchase engagement
- Target high-value customers with retention offers

---

## 2. Reduce Delivery Delays

Delivery delays negatively affect customer satisfaction.

**Recommended actions:**

- Identify regional delivery bottlenecks
- Improve fulfillment planning
- Monitor seller-level delivery performance
- Optimize logistics partnerships

---

## 3. Invest in High-Performing Categories

High-revenue categories can be used as growth drivers.

**Recommended actions:**

- Increase marketing investment
- Improve inventory planning
- Develop category-specific promotions
- Expand high-performing product ranges

---

## 4. Improve Low-Rated Categories

Categories generating strong revenue but weaker ratings represent an opportunity to improve customer experience.

**Recommended actions:**

- Investigate product quality issues
- Improve product information
- Analyze seller performance
- Identify recurring customer complaints

---

# 🧮 Customer Retention Analysis

A dedicated retention analysis was added to evaluate customer purchasing behavior beyond overall sales performance.

The analysis focuses on:

- First purchase date
- Repeat purchase behavior
- Customer order frequency
- Customer revenue
- Monthly customer cohorts
- Cohort retention
- Repeat customer rate

### Customer Lifecycle

```text
First Purchase
      ↓
Customer Activation
      ↓
Second Purchase
      ↓
Repeat Customer
      ↓
Long-Term Retention