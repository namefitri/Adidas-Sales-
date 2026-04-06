CREATE TABLE adidas_sales_retail (
    retailer VARCHAR(50),
    retailer_id INT,
    invoice_date DATE,
    region VARCHAR(50),
    state VARCHAR(50),
    city VARCHAR(50),
    product VARCHAR(100),
    price_per_unit DECIMAL(10,2),
    units_sold INT,
    total_sale DECIMAL(12,2),
    operating_profit DECIMAL(12,2),
    operating_margin DECIMAL(5,2),
    sales_method VARCHAR(50)
);

select * from adidas_sales_retail;

/*1. COMPANY'S TOTAL SALES PERFORMANCE*/
--KPI's Total 
SELECT 
	SUM(total_sale)AS total_revenue,
	SUM(units_sold) AS total_units_sold,
	SUM(operating_profit) AS total_operating_profit,
	AVG(operating_margin) AS average_profit_margin
FROM adidas_sales_retail;

/*2.Which products have the highest sales?
Objective: To determine which products are most in demand by customers.*/

SELECT 
    product,
	SUM(units_sold) AS units_sold,
    SUM(total_sale) AS revenue,
	AVG(operating_profit) AS avg_profit
FROM adidas_sales_retail
GROUP BY product
ORDER BY product DESC;

/*3.Which region contributes the most to sales?
Objective: Identify the best-performing region.*/
SELECT region, state, city,
	SUM(units_sold) AS units_sold
FROM adidas_sales_retail
GROUP BY region,state, city
ORDER BY units_sold DESC;

/*4.Which sales method is most effective?
Objective: To determine whether in-store or outlet sales are more profitable..*/

SELECT sales_method,
	SUM(total_sale) AS bighest_revenue
FROM adidas_sales_retail
GROUP BY sales_method
ORDER BY bighest_revenue DESC;

--Which sales method provides the highest margin?
SELECT sales_method,
	SUM(operating_margin) AS highest_margin
FROM adidas_sales_retail
GROUP BY sales_method
ORDER BY highest_margin DESC;

/*5.What is the sales trend over time?
Purpose: To observe monthly sales developments.*/

SELECT 
    DATE_TRUNC('month', invoice_date) AS monthly,
    SUM(total_sale) AS monthly_sales
FROM adidas_sales_retail
GROUP BY monthly
ORDER BY monthly;

--Which month has the highest sales?
SELECT 
    DATE_TRUNC('month', invoice_date) AS highest_monthly,
    SUM(total_sale) AS total_sale_monthly
FROM adidas_sales_retail
GROUP BY highest_monthly
ORDER BY total_sale_monthly DESC
LIMIT 1;

/*6. Which product has the highest profit margin?
Objective: To assess the company's operational efficiency.*/

SELECT product, 
	MAX(operating_margin) as highest_profit_margin
FROM adidas_sales_retail
GROUP BY product
ORDER BY highest_profit_margin;

--Is the profit margin stable on every transaction?
SELECT 
    DATE_TRUNC('month', invoice_date) AS month,
    AVG(operating_margin) AS avg_margin
FROM adidas_sales_retail
GROUP BY month
ORDER BY month;

/*Total operating profit for each product at each location,
but only for products priced under $35.00*/
SELECT 
    region,
    state,
    city,
    product,
    SUM(operating_profit) AS total_profit
FROM adidas_sales_retail
WHERE price_per_unit < 35.00
GROUP BY region, state, city, product
ORDER BY total_profit DESC;

