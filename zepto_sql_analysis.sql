drop table if exists zepto;

-- creating table zepto
CREATE TABLE zepto (
    sku_id SERIAL PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp NUMERIC(8,2),
    discountPercent NUMERIC(5,2),
    availableQuantity INTEGER,
    discountedSellingPrice NUMERIC(8,2),
    weightInGms INTEGER,
    outOfStock BOOLEAN,
    quantity INTEGER
);


-- counting no of rows
select count(*) from zepto;

-- sample data
select * from zepto
limit 10;

--checking null values
select * from zepto
where category is null
or
name is null
or
mrp is null
or
discountpercent is null
or
availablequantity is null
or
discountedsellingprice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

-- checking distict category
select distinct category
from zepto
order by category;

--product in stock vs out of stock
select outOfStock,count(sku_id)
from zepto
group by outOfStock ;

--product name present multiple times
select name,count(sku_id) as "number of skus"
from zepto
group by name
having count(sku_id) >1
order by count(sku_id) desc;

--data cleaning

-- products with price=0
select * from zepto
where mrp=0 or discountedsellingprice=0;

delete from zepto
where mrp =0;

--changing paisa into rupees
update zepto
set mrp= mrp/100.0,
discountedsellingprice=discountedsellingprice/100.0;

select mrp,discountedsellingprice from zepto;

--business insight question 

--Q1.find the top 10 best value products based on the diccount percentage
select distinct name,mrp,discountpercent
from zepto
order by discountpercent desc
limit 10;

--Q2. what are the products with high mrp but out of stock
select distinct name,mrp
from zepto
where outOfstock = true and mrp >200
order by mrp desc;

-- Q3. calculate estimated revenue for each category
select category,sum(discountedsellingprice * availableQuantity) as estimated_revenue
from zepto
group by category
order by estimated_revenue ;

--Q4. find all the products where mrp is greater than 500 and discount is less than 10%
select distinct name,mrp,discountpercent
from zepto
where mrp > 500 and discountpercent<10
order by mrp desc,discountpercent desc;

--Q5. identify the top 5 categories offering the highest averege discount percentage
select category,
ROUND(AVG(discountpercent),2) as avg_discount
from zepto
group by category
order by avg_discount desc
limit 5;

--Q6. find the price per gram for products above 100g and sort by best value.
select distinct name,weightInGms,discountedsellingprice,
round(discountedsellingprice/weightInGms,2) as price_per_gm
from zepto
where weightInGms > 100
order by price_per_gm;


--Q7.group the products into categories like low,medium,bulk
select distinct name,weightInGms,
case when weightinGms <1000 then 'low'
	 when weightInGms <5000 then 'medium'
	 else 'bulk'
	 end as weight_category
from zepto;

--Q8.what is the total inventory weight per category
select category,
sum(weightInGms * availableQuantity) as total_weight
from zepto
group by category
order by total_weight desc;











