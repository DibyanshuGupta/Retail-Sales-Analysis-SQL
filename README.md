## **Retail Sales Analysis Using SQL**

## 

### **Project Overview**



This project focuses on analyzing retail sales data using MySQL. The purpose is to explore sales transactions, understand customer purchasing behavior, and identify useful business insights using SQL queries.



###### Tools Used

•	MySQL 8.0

•	MySQL Workbench

•	Excel (for viewing the dataset)



###### Dataset Information



The dataset contains 1,987 sales transactions and 11 columns.

The columns include:

•	transactions\_id

•	sale\_date

•	sale\_time

•	customer\_id

•	gender

•	age

•	category

•	quantity

•	price\_per\_unit

•	cogs

•	total\_sale



###### Data Cleaning

The following checks were performed:

•	Checked for missing values.

•	Checked for duplicate transaction IDs.

•	Checked for invalid customer ages.

•	Checked for invalid quantities and sales amounts.

The missing-value check returned 0 records.



###### Business Questions and Analysis



The SQL analysis explored questions such as:

1\.	What is the total number of transactions?

2\.	What is the total sales revenue?

3\.	Which product category generates the highest revenue?

4\.	How do sales compare between male and female customers?

5\.	Which customers spend the most?

6\.	Which month generates the highest revenue?

7\.	What is the busiest sales hour?

8\.	Which time of day generates the highest revenue?

9\.	What is the average customer age by product category?



###### Key Findings



•	Total transactions: 1,987

•	Unique customers: 155

•	Total sales revenue: 908,344

•	Highest-revenue category: Electronics (162,350)

•	Highest-revenue month: December (141,025)

•	Highest-revenue time period: Evening (572,420)

•	Busiest hour by quantity sold: 7 PM (610 units)



###### Project Structure



•	data/ – Original dataset

•	sql/ – SQL queries used for analysis

•	screenshots/ – Screenshots of SQL results



##### 

##### Conclusion

This project helped me practice SQL concepts such as SELECT, WHERE, GROUP BY, ORDER BY, aggregate functions, CASE statements, and date and time functions.

It also helped me understand how SQL can be used to explore retail data and discover useful business insights.



