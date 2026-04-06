# 👟 Adidas Retail Sales Analysis | SQL Data Analytics Project

This project analyzes Adidas retail sales data using SQL to evaluate company sales performance, operational profitability, sales channel effectiveness, and time-based sales trends across different regions.

The analysis applies an Exploratory Data Analysis (EDA) approach to transform transactional retail data into actionable business insights that support strategic decision-making.

The dataset includes retailer information, geographic locations, products, pricing, units sold, operating profit, profit margins, and sales methods.

---

## 🎯 Project Objectives
- Measure overall company sales performance
- Identify top-performing products
- Determine regions contributing the most to sales
- Evaluate sales method effectiveness
- Analyze monthly sales trends
- Assess profit margin stability

---

## 🔎 Analysis Workflow

### 1️⃣ Data Preparation
- Created retail sales table using SQL schema design
- Defined structured data types:
  - Revenue & Profit → DECIMAL
  - Units Sold → INTEGER
  - Invoice Date → DATE
  - Product & Location → VARCHAR

### 2️⃣ Exploratory Data Analysis (EDA)

SQL queries were used to perform:

#### 📊 Company Performance KPI
- Total revenue
- Total units sold
- Total operating profit
- Average operating margin

#### 🛍 Product Performance Analysis
- Highest-selling products
- Revenue and average profit per product

#### 🌎 Regional Sales Analysis
- Sales contribution by region, state, and city
- Identification of best-performing locations

#### 💼 Sales Method Effectiveness
- Revenue comparison across sales channels
- Profit margin analysis by sales method

#### 📈 Time Series Analysis
- Monthly sales trends
- Highest-performing sales month identification

#### 💰 Profitability Analysis
- Products with highest profit margins
- Monthly margin stability analysis
- Location-based profit analysis for lower-priced products (< $35)

---

## 📈 Key Insights (Sample Findings)
- Certain products significantly dominate total sales
- Sales methods impact revenue performance differently
- Geographic regions show varied sales contributions
- Monthly trends reveal demand seasonality
- Profit margins indicate operational efficiency levels

---

## 🧠 SQL Skills Demonstrated
- Table Creation (`CREATE TABLE`)
- Aggregation Functions (`SUM`, `AVG`, `MAX`)
- Time-Series Analysis (`DATE_TRUNC`)
- Grouping & Sorting (`GROUP BY`, `ORDER BY`)
- KPI Development
- Conditional Filtering (`WHERE`)
- Business-Focused Analytical SQL Queries

---

## 🛠 Tools & Technologies
- PostgreSQL
- SQL
- Data Analysis
- Exploratory Data Analysis (EDA)
- Retail Analytics

---

## 🚀 Business Value
This analysis helps retail businesses understand:
- product performance,
- sales channel efficiency,
- regional profitability distribution,
- and sales trends for better strategic planning.
