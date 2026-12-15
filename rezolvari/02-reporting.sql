USE sales_db;

-- EX-1
SELECT *
FROM sales_db.sales
ORDER BY unit_price DESC

-- EX-2
SELECT *
FROM sales_db.sales
ORDER BY sold_at DESC LIMIT 5

-- EX-3
SELECT *
FROM sales_db.sales
ORDER BY region ASC, unit_price DESC

-- EX-4
SELECT *
FROM sales_db.sales
ORDER BY id LIMIT 10 OFFSET 10

-- EX-5
SELECT COUNT(*)
FROM sales_db.sales

-- EX-6
SELECT SUM(quantity * unit_price)
FROM sales_db.sales

-- EX-7
SELECT ROUND(AVG(unit_price), 2)
FROM sales_db.sales

-- EX-8
SELECT MAX(quantity * unit_price)
FROM sales_db.sales

-- EX-9
SELECT COUNT(DISTINCT product)
FROM sales_db.sales

-- EX-10
SELECT region, SUM(unit_price * quantity) AS 'Total'
FROM sales_db.sales
GROUP BY region
ORDER BY Total DESC

-- EX-11
SELECT salesperson, SUM(unit_price * quantity) AS 'Total'
FROM sales_db.sales
GROUP BY salesperson
ORDER BY Total DESC

-- EX-12
SELECT product, SUM(quantity) AS 'Total'
FROM sales_db.sales
GROUP BY product
ORDER BY Total DESC

-- EX-13
SELECT product, ROUND(AVG(unit_price), 2) AS 'Total'
FROM sales_db.sales
GROUP BY product
ORDER BY Total DESC

-- EX-14
SELECT salesperson, COUNT(*) AS 'Total'
FROM sales_db.sales
GROUP BY salesperson
HAVING COUNT(*) > 5
ORDER BY Total DESC

-- EX-15
SELECT product, SUM(quantity * unit_price) AS 'Total'
FROM sales_db.sales
GROUP BY product
HAVING Total > 30000
ORDER BY Total DESC

-- EX-16
SELECT UPPER(salesperson), LOWER(region)
FROM sales_db.sales

-- EX-17
SELECT SUBSTRING(SUBSTRING_INDEX(salesperson, ' ', -1), 1,1) AS 'Last name'
FROM sales_db.sales

-- EX-18
SELECT CONCAT(salesperson, ' - ', region) AS 'Name + region'
FROM sales_db.sales

-- EX-19
SELECT *
FROM sales_db.sales
WHERE YEAR(sold_at) = 2025

-- EX-20
SELECT DATE_FORMAT(sold_at, '%Y-%m') as 'data', SUM(quantity) as 'nr. vanzari'
FROM sales_db.sales
GROUP BY DATE_FORMAT(sold_at, '%Y-%m')

-- EX-21
SELECT *
FROM sales_db.sales
WHERE DATEDIFF('2026-04-30', sold_at) < 60

-- EX-22
SELECT id,  DATEDIFF(NOW(), sold_at) as 'Zile de la vanzare'
FROM sales_db.sales

-- EX-23
SELECT DATE_FORMAT(sold_at, '%d %M %Y, %H:%i')
FROM sales_db.sales

-- CH-1
SELECT DATE_FORMAT(sold_at, '%Y-%m') AS 'Luna', COUNT(*) AS 'nr. vanzari', SUM(quantity) AS 'cantitate produse'
     , SUM(unit_price * quantity) AS 'pret total'
FROM sales_db.sales
GROUP BY DATE_FORMAT(sold_at, '%Y-%m')

-- CH-2
SELECT salesperson, CONCAT(FORMAT(SUM(unit_price * quantity), 2), ' RON') as 'Total'
FROM sales_db.sales
GROUP BY salesperson
ORDER BY Total DESC LIMIT 3

-- CH-3
SELECT region, product, cantitate
from ( SELECT
        region,
        product,
        SUM(quantity) AS cantitate,
        ROW_NUMBER() OVER (PARTITION BY region ORDER BY SUM(quantity) DESC) as rn
    FROM sales
    GROUP BY region, product) as t
where rn=1;

-- PR-1
SELECT DATE(sold_at), COUNT(*), SUM(unit_price * quantity)
FROM sales
Group By DATE(sold_at)

-- PR-2
SELECT product, SUM(quantity * unit_price) AS 'Total', SUM(quantity) AS 'Cantitate',
       SUM(quantity * unit_price) / SUM(quantity) AS 'Pret mediu'
FROM sales
Group By product

-- PR-3
SELECT salesperson, MAX(sold_at) as 'Ultima vanzare'
FROM sales
GROUP BY salesperson

-- PR-4
SELECT region, salesperson, Vanzare
FROM (
    SELECT
        region,
        salesperson,
        SUM(quantity * unit_price) as Vanzare,
        ROW_NUMBER() OVER (PARTITION BY region ORDER BY SUM(quantity * unit_price) DESC ) as rn
    FROM sales
    GROUP BY region, salesperson) as t
WHERE rn = 1;



SELECT DATE_FORMAT(sold_at, '%m/%y') as 'Luna', COUNT(product) as 'nr. produse'
FROM sales
GROUP BY DATE_FORMAT(sold_at, '%m/%y')

-- PR-5
SELECT DATE_FORMAT(sold_at, '%m/%y') as 'Luna', COUNT(product) as 'nr. produse'
FROM sales
GROUP BY DATE_FORMAT(sold_at, '%m/%y')

-- PR-6
SELECT salesperson, sold_at
FROM sales
GROUP BY salesperson, sold_at
HAVING SUM(quantity * unit_price) > 15000
ORDER BY SUM(quantity * unit_price) DESC

-- PR-7
SELECT 
    product,
    SUM(quantity) AS total_vandut
FROM sales
WHERE DATEDIFF('2026-04-30', sold_at) BETWEEN 0 AND 89
GROUP BY product;

-- PR-8
SELECT salesperson, product
FROM sales
GROUP BY salesperson, product
HAVING count(DISTINCT unit_price) > 1

-- PR-9
SELECT salesperson, FORMAT(AVG(quantity * unit_price), 2) AS medie_tranzactie
FROM sales
GROUP BY salesperson

-- PR-10
SELECT month ,revenue,revenue-lag(revenue) over (ORDER BY month) as delta_vs_prev_month
From(
       select  date_format(sold_at,'%Y-%m') as month,
       SUM(quantity*unit_price) as revenue
       from sales
       Group By month
    ) as monthly
order by month;

-- PR-11
select  region,
        sum(quantity*unit_price) as region_revenue,
        round(sum(quantity*unit_price)*100/( select sum(quantity*unit_price) from sales), 2) as pct_total
from sales
group by region

-- PR-12
select quarter_label, product, total_revenue, rn
from (
        select
             concat(year(sales.sold_at),'-q',QUARTER(sales.sold_at)) as quarter_label,
             product,
             sum(sales.quantity*sales.unit_price)as total_revenue,
             ROW_NUMBER() over (
                     PARTITION BY  concat(year(sales.sold_at),'-q',QUARTER(sales.sold_at))
                     ORDER BY sum(sales.quantity*sales.unit_price) desc
                 ) as rn
        From sales
        GROUP BY quarter_label ,product
     )t
GROUP BY quarter_label, product
HAVING rn = 1