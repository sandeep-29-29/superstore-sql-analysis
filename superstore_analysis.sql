-- SUPERSTORE SALES ANALYSIS PROJECT
-- Author: Sandeep Udharam
-- Dataset: Sample Superstore (9994 rows)
-- Tool: MySQL Workbench
-- Q1: Most profitable region
select region,round(sum(profit)) as total_profit from samplesuperstore
group by region
order by total_profit desc;

-- Q2: Category profit margin
select category, round(sum(profit)/sum(sales) * 100,2) as profit_margin from samplesuperstore
group by category
order by profit_margin desc;
SELECT * FROM samplesuperstore LIMIT 1;
-- Q3Top 5 Sub-Categories by total sales
select `Sub-Category`, round(sum(sales),2) as total_sales from samplesuperstore
group by `Sub-Category`
order by total_sales desc
limit 5;
-- Q4: Which ship mode is most frequently used?
select `Ship Mode`,count(`Ship Mode`) from samplesuperstore
group by `Ship Mode`
order by count(`Ship Mode`) desc;
-- Q5: States running at a net loss (total profit < 0)
select State,sum(profit) as total_profit from samplesuperstore
group by state
having total_profit < 0;
-- Q6: Sub-categories losing money despite high sales
select `Sub-Category`,round(sum(sales),2) as total_sales,round(sum(profit),2) as total_profit from samplesuperstore
group by `Sub-Category`
HAVING SUM(Profit) < 0
order by total_sales desc;
-- Q7: Which customer segment receives highest average discount?
select Segment,round(avg(Discount),2) as average_discount from samplesuperstore
group by segment
order by average_discount;
-- Q8: Impact of discount on profit - do higher discounts hurt profitability?
SELECT 
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount BETWEEN 0.1 AND 0.3 THEN 'Low'
        WHEN Discount > 0.3 THEN 'High'
    END AS discount_category,
    ROUND(AVG(Profit), 2) AS avg_profit
FROM samplesuperstore
GROUP BY discount_category
ORDER BY avg_profit DESC;
-- Q9: Top performing sub-category in each region by profit
WITH regional_profit AS (
    SELECT Region, `Sub-Category`,
           ROUND(SUM(Profit), 2) AS total_profit,
           RANK() OVER(PARTITION BY Region ORDER BY SUM(Profit) DESC) AS rn
    FROM samplesuperstore
    GROUP BY Region, `Sub-Category`
)
SELECT Region, `Sub-Category`, total_profit
FROM regional_profit
WHERE rn = 1;
-- Q10: Which ship mode generates highest average profit per order?
select `Ship Mode`, round(avg(profit),2) as average_profit  from samplesuperstore
group by `Ship Mode`
order by average_profit desc;
