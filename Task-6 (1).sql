CREATE DATABASE Task6;
USE Task6;

-- Create table: online_sales
CREATE TABLE IF NOT EXISTS online_sales (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id VARCHAR(64) NOT NULL,
  order_date DATETIME NOT NULL,
  amount DECIMAL(12,2) DEFAULT 0.00,
  product_id INT NULL,
  customer_id INT NULL,
  quantity INT DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY ux_order_id (order_id),
  INDEX idx_order_date (order_date)
);

-- Insert sample data
INSERT INTO online_sales (order_id, order_date, amount, product_id) VALUES
('ORD001','2023-01-05 10:12:00',100.00,101),
('ORD002','2023-01-15 14:20:00',50.00,102),
('ORD003','2023-02-02 09:05:00',200.00,103),
('ORD004','2023-02-20 16:30:00',75.50,101),
('ORD005','2023-03-10 11:00:00',120.00,104),
('ORD006','2023-03-15 12:30:00',80.00,105),
('ORD007','2023-03-20 18:10:00',50.00,106),
('ORD008','2023-04-05 09:45:00',300.00,107),
('ORD009','2023-04-18 13:15:00',20.00,101),
('ORD010','2023-05-02 10:00:00',500.00,108),
('ORD011','2023-05-10 15:40:00',150.00,109),
('ORD012','2023-06-21 08:20:00',60.00,110),
('ORD013','2023-06-25 19:55:00',40.00,111),
('ORD014','2024-01-03 10:00:00',700.00,120),
('ORD015','2024-01-15 11:11:11',50.00,121);

-- Monthly revenue and order volume
SELECT
  YEAR(order_date) AS order_year,
  MONTH(order_date) AS order_month,
  SUM(COALESCE(amount, 0)) AS total_revenue,
  COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date);

-- Top 3 months by revenue
SELECT
  YEAR(order_date) AS order_year,
  MONTH(order_date) AS order_month,
  SUM(COALESCE(amount,0)) AS total_revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY total_revenue DESC
LIMIT 3;

-- Monthly revenue, volume, and avg order value
SELECT
  YEAR(order_date) AS order_year,
  MONTH(order_date) AS order_month,
  SUM(COALESCE(amount,0)) AS total_revenue,
  COUNT(DISTINCT order_id) AS order_volume,
  ROUND(SUM(COALESCE(amount,0)) / NULLIF(COUNT(DISTINCT order_id),0), 2) AS avg_order_value
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date);

-- Cumulative revenue using CTE
WITH monthly AS (
  SELECT
    YEAR(order_date) AS y,
    MONTH(order_date) AS m,
    SUM(COALESCE(amount,0)) AS total_revenue
  FROM online_sales
  GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT
  y AS order_year,
  m AS order_month,
  total_revenue,
  SUM(total_revenue) OVER (ORDER BY y, m ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_revenue
FROM monthly
ORDER BY y, m;

-- Create view for monthly sales summary
CREATE OR REPLACE VIEW monthly_sales_summary AS
SELECT
  YEAR(order_date) AS order_year,
  MONTH(order_date) AS order_month,
  SUM(COALESCE(amount,0)) AS total_revenue,
  COUNT(DISTINCT order_id) AS order_volume,
  ROUND(SUM(COALESCE(amount,0)) / NULLIF(COUNT(DISTINCT order_id),0),2) AS avg_order_value
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date);

-- Select from view
SELECT * FROM monthly_sales_summary ORDER BY order_year, order_month;
