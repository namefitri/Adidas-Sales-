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
drop table adidas_sales_retail;

INSERT INTO adidas_sales_retail VALUES
('Foot Locker',1185732,'2020-01-01','Midwest','Illinois','Chicago','Men''s Street',50.00,1200,600000,300000,50.00,'In-store'),
('Foot Locker',1185732,'2020-02-01','Midwest','Illinois','Chicago','Men''s Athletic',50.00,1000,500000,150000,30.00,'In-store'),
('Foot Locker',1185732,'2020-03-01','Midwest','Illinois','Chicago','Women''s Apparel',40.00,1000,400000,140000,35.00,'In-store'),
('Walmart',1185732,'2020-04-01','Northeast','New York','New York','Women''s Apparel',45.00,850,382500,133875,35.00,'Online'),
('Walmart',1185732,'2020-05-01','Northeast','New York','New York','Men''s Apparel',60.00,900,540000,162000,30.00,'Online'),
('Walmart',1185732,'2020-06-01','Southeast','Florida','Miami','Women''s Apparel',50.00,1000,500000,125000,25.00,'Online'),
('Sport Direct',1185732,'2020-07-01','Southeast','Florida','Miami','Men''s Street',50.00,1250,625000,312500,50.00,'In-store'),
('Sport Direct',1185732,'2020-08-01','West','California','San Fransisco','Men''s Athletic',50.00,900,450000,135000,30.00,'Outlet'),
('Kohl ''s',1185732,'2020-01-21','West','California','San Fransisco','Women''s Apparel',40.00,950,380000,133000,35.00,'Outlet'),
('Kohl ''s',1185732,'2020-01-22','West','California','San Fransisco','Women''s Apparel',45.00,825,371250,129938,35.00,'Outlet');

/*1. PERFORMA SELURUH TOTAL PENJUALAN PERUSAHAAN*/
--KPI's Total 
SELECT 
	SUM(total_sale)AS total_revenue,
	SUM(units_sold) AS total_units_sold,
	SUM(operating_profit) AS total_operating_profit,
	AVG(operating_margin) AS average_profit_margin
FROM adidas_sales_retail;

/*2.Produk apa yang memiliki penjualan tertinggi?
Tujuan: Mengetahui produk yang paling diminati pelanggan.*/

--Produk apa yang menghasilkan penjualan tertinggi
--Which product generates the highest sales?
SELECT 
    product,
	SUM(units_sold) AS units_sold,
    SUM(total_sale) AS revenue,
	AVG(operating_profit) AS avg_profit
FROM adidas_sales_retail
GROUP BY product
ORDER BY product DESC;

/*3.Wilayah mana yang memberikan kontribusi penjualan terbesar?
Tujuan: Mengidentifikasi wilayah dengan performa terbaik.*/
--Which region contributes the most to sales?
SELECT region, state, city,
	SUM(units_sold) AS units_sold
FROM adidas_sales_retail
GROUP BY region,state, city
ORDER BY units_sold DESC;

/*4.Metode penjualan mana yang paling efektif?
Tujuan: Mengetahui apakah In-store atau Outlet lebih menguntungkan.*/

--Metode penjualan mana yang menghasilkan revenue terbesar?
--Which sales method generates the greatest revenue?
SELECT sales_method,
	SUM(total_sale) AS bighest_revenue
FROM adidas_sales_retail
GROUP BY sales_method
ORDER BY bighest_revenue DESC;

--Metode penjualan mana yang memberikan margin tertinggi?
SELECT sales_method,
	SUM(operating_margin) AS highest_margin
FROM adidas_sales_retail
GROUP BY sales_method
ORDER BY highest_margin DESC;

/*5.Bagaimana tren penjualan dari waktu ke waktu?
Tujuan: Melihat perkembangan penjualan setiap bulan.*/

--Bagaimana tren penjualan tiap bulan?
--What is the sales trend each month?
SELECT 
    DATE_TRUNC('month', invoice_date) AS monthly,
    SUM(total_sale) AS monthly_sales
FROM adidas_sales_retail
GROUP BY monthly
ORDER BY monthly;

--Bulan apa yang memiliki penjualan tertinggi?
SELECT 
    DATE_TRUNC('month', invoice_date) AS highest_monthly,
    SUM(total_sale) AS total_sale_monthly
FROM adidas_sales_retail
GROUP BY highest_monthly
ORDER BY total_sale_monthly DESC
LIMIT 1;

/*6.Apakah margin keuntungan sudah optimal?
Tujuan: Menilai efisiensi operasional perusahaan.*/

--Produk mana yang memiliki margin keuntungan tertinggi?
SELECT product, 
	MAX(operating_margin) as highest_profit_margin
FROM adidas_sales_retail
GROUP BY product
ORDER BY highest_profit_margin;

--Apakah margin keuntungan stabil di setiap transaksi?
SELECT 
    DATE_TRUNC('month', invoice_date) AS month,
    AVG(operating_margin) AS avg_margin
FROM adidas_sales_retail
GROUP BY month
ORDER BY month;

/*Total keuntungan (operating profit) dari setiap produk di setiap lokasi,
tetapi hanya untuk produk yang harganya di bawah $35.00*/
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

