/*
Section 1 — Customer Demographics Analysis

1 Which gender generates the highest total revenue?

2 Which age group contributes the most revenue?

3 Which age group purchases most frequently?

4 Which gender spends the most on average per purchase?

Section 2 — Seasonal Trends

5 Which season generates the highest sales revenue?

6 What is the average purchase price per season?

7 Which season has the highest average discount?

Section 3 — Product & Category Performance

8 Which product category generates the highest revenue?

9 What is the average product price by category?

10 Which products have the highest average selling price?

Section 4 — Discount Strategy Analysis

11 Which category receives the highest average discount?

12 Which products receive the largest discounts?

13 What percentage of purchases receive discounts above 30%?

14 Do higher discounts lead to more purchases?

Section 5 — Customer Sentiment Analysis

15 What percentage of customers report each sentiment?

16 Does sentiment vary by season?

17 Which category receives the most negative sentiment?

18 Which products receive the most negative feedback?

Section 6 — Customer Loyalty Analysis

19 Do repeat customers have higher positive sentiment?

20 Which customer segment (Age × Gender × Category) shows the most positive sentiment?

Bonus Advanced SQL Question (Senior Level)

21 Which factors most influence customer sentiment based on category, discount levels, customer age, and previous purchase behavior?

*/

SELECT * FROM synthetic_shopping_data.synthetic_shopping;



# 1 Which gender generates the highest total revenue?
SELECT customer_gender,round(sum(actual_price),2) as total_revenue 
FROM synthetic_shopping_data.synthetic_shopping
where customer_gender is not null and actual_price is not null
group by customer_gender
order by total_revenue desc;


# 2 Which age group contributes the most revenue?
SELECT 
CASE WHEN customer_age BETWEEN 18 AND 27 THEN '18-27' 
WHEN customer_age BETWEEN 28 AND 37 THEN '28-37' 
WHEN customer_age BETWEEN 38 AND 47 THEN '38-47' 
WHEN customer_age BETWEEN 48 AND 57 THEN '48-57' 
WHEN customer_age BETWEEN 58 AND 67 THEN '58-67'
ELSE "68 & above" end age_group,round(sum(actual_price),2) as total_revenue 
FROM synthetic_shopping_data.synthetic_shopping
where customer_age is not null and actual_price is not null
group by age_group
order by total_revenue desc;


# 3 Which age group purchases most frequently?
SELECT 
CASE WHEN customer_age BETWEEN 18 AND 27 THEN '18-27' 
WHEN customer_age BETWEEN 28 AND 37 THEN '28-37' 
WHEN customer_age BETWEEN 38 AND 47 THEN '38-47' 
WHEN customer_age BETWEEN 48 AND 57 THEN '48-57' 
WHEN customer_age BETWEEN 58 AND 67 THEN '58-67'
ELSE "68 & above" end age_group,count(*) as total_purchases
FROM synthetic_shopping_data.synthetic_shopping
where customer_age is not null and actual_price is not null
group by age_group
order by total_purchases desc;

# 4 Which gender spends the most on average per purchase?
SELECT customer_gender,round(avg(actual_price),2) as avg_purchase_price 
FROM synthetic_shopping_data.synthetic_shopping
where customer_age is not null and actual_price is not null
group by customer_gender
order by avg_purchase_price desc;

# 5 Which season generates the highest sales revenue?
SELECT season,round(sum(actual_price),2) as total_revenue 
FROM synthetic_shopping_data.synthetic_shopping
where season is not null and actual_price is not null
group by season
order by total_revenue desc;


# 6 What is the average purchase price per season?
SELECT season,round(avg(actual_price),2) as avg_purchase_price 
FROM synthetic_shopping_data.synthetic_shopping
where season is not null and actual_price is not null
group by season
order by avg_purchase_price desc;

# 7 Which season has the highest average discount?
SELECT season,round(avg(discount_applied),2) as avg_discount_applied 
FROM synthetic_shopping_data.synthetic_shopping
where season is not null and discount_applied is not null
group by season
order by avg_discount_applied desc;

# 8 Which product category generates the highest revenue?
SELECT category,round(sum(actual_price),2) as total_revenue 
FROM synthetic_shopping_data.synthetic_shopping
where category is not null and actual_price is not null
group by category
order by total_revenue desc;

# 9 What is the average product price by category?
SELECT category,round(avg(actual_price),2) as avg_purchase_price 
FROM synthetic_shopping_data.synthetic_shopping
where category is not null and actual_price is not null
group by category
order by avg_purchase_price desc;

# 10 Which products have the highest average selling price?
SELECT product,round(avg(actual_price-(actual_price*(1-discount_applied/100))),2) as avg_selling_price 
FROM synthetic_shopping_data.synthetic_shopping
where product is not null and actual_price is not null
group by product
order by avg_selling_price desc;

# 11 Which category receives the highest average discount?
SELECT category,round(avg(discount_applied),2) as avg_discount_applied 
FROM synthetic_shopping_data.synthetic_shopping
where category is not null and discount_applied is not null
group by category
order by avg_discount_applied desc;

# 12 Which products receive the largest discounts?
SELECT product,round(avg(discount_applied),2) as avg_discount_applied 
FROM synthetic_shopping_data.synthetic_shopping
where product is not null and discount_applied is not null
group by product
order by avg_discount_applied desc;

# 13 What percentage of purchases receive discounts above 30%?
SELECT 
case when discount_applied>30 then "discount above 30%"
else "<=30%" end as discount_above_30_or_not,
round((count(*)*100.0/(sum(count(*)) over())),2) as pct_distribution
FROM synthetic_shopping_data.synthetic_shopping
where discount_applied is not null
group by discount_above_30_or_not
order by pct_distribution desc;

# 14 Do higher discounts lead to more purchases?
SELECT 
case when discount_applied>30 then ">30% Discount"
else "≤30% Discount" end as discount_category,
round((count(*)*100.0/(sum(count(*)) over())),2) as pct_distribution
FROM synthetic_shopping_data.synthetic_shopping
where discount_applied is not null
group by discount_category
order by pct_distribution desc;


# 15 What percentage of customers report each sentiment?
SELECT customer_sentiments,
round((count(*)*100.0/(sum(count(*)) over())),2) as pct_distribution
FROM synthetic_shopping_data.synthetic_shopping
where customer_sentiments is not null 
group by customer_sentiments
order by pct_distribution desc;

# 16 Does sentiment vary by season?
SELECT season,
round(sum(case when customer_sentiments="Positive" then 1 else 0 end)*100.0/count(*) ,2) as pct_Positive_distribution,
round(sum(case when customer_sentiments="Negative" then 1 else 0 end)*100.0/count(*) ,2) as pct_Negative_distribution,
round(sum(case when customer_sentiments="Neutral" then 1 else 0 end)*100.0/count(*) ,2) as pct_Neutral_distribution
FROM synthetic_shopping_data.synthetic_shopping
where season is not null and customer_sentiments is not null
group by season;


# 17 Which category receives the most negative sentiment?
SELECT category,
round(sum(case when customer_sentiments="Negative" then 1 else 0 end)*100.0/count(*) ,2) as pct_Negative_distribution
FROM synthetic_shopping_data.synthetic_shopping
where category is not null and customer_sentiments is not null
group by category
order by pct_Negative_distribution desc;


# 18 Which products receive the most negative feedback?
SELECT product,
round(sum(case when customer_sentiments="Negative" then 1 else 0 end)*100.0/count(*) ,2) as pct_Negative_distribution
FROM synthetic_shopping_data.synthetic_shopping
where product is not null and customer_sentiments is not null
group by product
order by pct_Negative_distribution desc;


# 19 Do repeat customers have higher positive sentiment?
SELECT 
CASE 
    WHEN Previous_Sales > 0 THEN 'Repeat Customer'
    ELSE 'New Customer'
END AS customer_type,
ROUND(
SUM(CASE WHEN customer_sentiments = 'Positive' THEN 1 ELSE 0 END) * 100.0 
/ COUNT(*),2) AS positive_sentiment_pct
FROM synthetic_shopping_data.synthetic_shopping
WHERE Previous_Sales IS NOT NULL AND customer_sentiments IS NOT NULL
GROUP BY customer_type;


# 20 Which customer segment (Age × Gender × Category) shows the most positive sentiment?
SELECT 
CASE 
WHEN customer_age BETWEEN 18 AND 27 THEN '18-27'
WHEN customer_age BETWEEN 28 AND 37 THEN '28-37'
WHEN customer_age BETWEEN 38 AND 47 THEN '38-47'
WHEN customer_age BETWEEN 48 AND 57 THEN '48-57'
WHEN customer_age BETWEEN 58 AND 67 THEN '58-67'
ELSE '68+'
END AS age_group,customer_gender,category,COUNT(*) AS positive_reviews
FROM synthetic_shopping_data.synthetic_shopping
WHERE customer_sentiments = 'Positive' AND customer_age IS NOT NULL AND customer_gender IS NOT NULL
AND category IS NOT NULL
GROUP BY age_group, customer_gender, category
ORDER BY positive_reviews DESC;

















