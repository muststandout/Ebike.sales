# Ebike.sales
# Bike Store Sales & Business Analysis | MySQL

## Project Overview

This project explores a relational bike store database using **MySQL** to investigate sales performance, customer purchasing behavior, product demand, inventory availability, and employee performance.

The goal is to transform raw transactional data into meaningful business information that can help management understand revenue drivers, identify valuable customers, monitor inventory, and evaluate sales performance.

## Dataset

**Source:** [Bike Store Sample Database – Kaggle](https://www.kaggle.com/datasets/dillonmyrick/bike-store-sample-database/data)

The dataset contains nine interconnected tables covering:

- **Sales:** Orders, order items, customers, stores, and staff.
- **Production:** Products, brands, categories, and inventory stocks.

## Business Questions & Analysis

This project explores several business questions through SQL queries:

| Business Question | Analysis |
|---|---|
| Which brands and product categories generate the most revenue? | Compared gross and net revenue across brands and categories. |
| Who are the most valuable customers? | Identified repeat customers whose total spending exceeds the average customer spending. |
| Which products are performing best? | Ranked the top two best-selling products within each category. |
| Where are orders coming from? | Analyzed order volume across different states. |
| Are there any inventory shortages? | Identified products with zero available stock. |
| Who are the top-performing sales employees? | Ranked employees by net sales within each store. |
| How is the workforce structured? | Examined employee-to-manager relationships and active staff members. |
| How can products be segmented by price? | Created pricing tiers to categorize products based on list price. |

## SQL Skills Demonstrated

- **Joins:** Combined multiple relational tables using INNER JOIN and LEFT JOIN.
- **Aggregations:** Used SUM(), COUNT(), and AVG() to calculate business metrics.
- **CTEs:** Structured complex queries into readable and reusable sections.
- **CASE Statements:** Created custom product price categories.
- **Window Functions:** Applied DENSE_RANK() to rank employees and products.
- **Subqueries & CROSS JOIN:** Compared individual customer spending against average customer spending.
- **Data Transformation:** Used CONCAT(), COALESCE(), and ROUND() to improve query output and readability.

## Business Value

The analysis demonstrates how SQL can support retail business decisions by helping management:

- Understand which brands and categories contribute to sales revenue.
- Identify high-value customers for customer retention strategies.
- Recognize popular products to support purchasing and merchandising decisions.
- Detect inventory shortages and potential restocking needs.
- Evaluate employee sales performance across different store locations.

## Conclusion

This project demonstrates my ability to use SQL to navigate relational databases, combine information across multiple tables, and translate transactional data into business-focused analysis.

Rather than simply retrieving records, the focus was on answering practical business questions that could support sales, inventory, customer, and operational decisions.

## Answering The Business Questions
**Total order placed by customers by state**

<img width="490" height="272" alt="image" src="https://github.com/user-attachments/assets/77cf5d8a-d49d-4d5c-9a52-3d03b7dad8a3" />

**Total revenues generated**

<img width="614" height="759" alt="image" src="https://github.com/user-attachments/assets/6c641b74-bdad-4afc-89e8-a930213e7c8c" />

**Customers who has spent more than the average**

<img width="605" height="983" alt="image" src="https://github.com/user-attachments/assets/51985662-62c2-4077-8d9c-ccb4af5de790" />

**Items that are in need of a restock**

<img width="376" height="604" alt="image" src="https://github.com/user-attachments/assets/9db58c76-48b9-4d1f-8cb5-db1ccfdd5e93" />

**Staff informations and relationships**

<img width="1272" height="323" alt="image" src="https://github.com/user-attachments/assets/336d29c1-42a0-46f1-aae6-f0d5adea8c85" />

**Comparing the Sales between stores**

<img width="660" height="830" alt="image" src="https://github.com/user-attachments/assets/b8593490-fecf-4437-892c-993473114c5d" />

**Top 2 sellers**

<img width="718" height="523" alt="image" src="https://github.com/user-attachments/assets/657815c0-3141-4ec7-9a69-2ffd4d888493" />
<img width="692" height="904" alt="image" src="https://github.com/user-attachments/assets/e1b0a89e-1a9c-4f96-bc31-27206bd35535" />



