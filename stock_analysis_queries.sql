use stock_analysis;
select count(*) AS total_rows from stock_data_2024;
select * from stock_data_2024 limit 10;

-- AVERAGE CLOSING PRICE PER STOCK
select stock ,
round(avg(close),2) as avg_close,
round(min(close),2) as min_close,
round(max(close),2) as max_close,
round(max(close)-min(close),2) as price_range
from stock_data_2024
group by stock
order by avg_close desc;

-- BEST AND WORST DAY PER STOCK
select stock ,
round(max(high),2)as best_day_price,
round(min(low),2) as worst_day_price,
round(max(high)-min(low),2) as total_range
from stock_data_2024
group by stock
order by total_range desc;

-- MONTHLY AVERAGE CLOSING PRICE
select stock,
month(date) as month,
round(avg(close),2) as avg_monthly_close
from stock_data_2024
group by stock,month(date)
order by stock ,month;

-- TOP 10 HIGHEST VOLUME DAYS PER STOCK
select stock,date,
round(close,2) as close_price, volume
from stock_data_2024
order by volume desc
limit 10;

-- COMPLETE STOCK SUMMARY
select Stock,
    ROUND(AVG(Close), 2) AS avg_price,
    ROUND(MIN(Close), 2) AS min_price,
    ROUND(MAX(Close), 2) AS max_price,
    ROUND(AVG(Volume), 0) AS avg_daily_volume,
    ROUND((MAX(Close) - MIN(Close)) / MIN(Close) * 100, 2) AS price_growth_pct
FROM stock_data_2024
GROUP BY Stock
ORDER BY price_growth_pct DESC;