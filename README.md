# Kenyan E-Commerce Store Analysis | SQL

**Tools:** SQL (PostgreSQL), Excel
**Dataset:** 16,050 rows - 1,000 customers, 5,000 orders, 10,000 order items, 50 products

## Business Problem
A Kenyan e-commerce store was growing fast but didn't know where the money was coming from.
Management asked 3 questions:
1. Which city brings the most revenue?
2. Who are our most valuable customers?
3. Which products should we stock more of?

## Key Findings

### 1. Kisumu Beats Nairobi - The Surprise
Most people assume Nairobi is #1. The data says otherwise.
- Kisumu: KES 2,398,560.74
- Nairobi: KES 2,380,075.86
- Mombasa: KES 2,326,521.62
- Eldoret: KES 2,005,237.30
- Nakuru: KES 1,649,868.14

**Recommendation:** Shift marketing budget to Kisumu, investigate why Nakuru is underperforming.

### 2. 99.6% of Customers Actually Buy
Only 4 out of 1,000 customers never placed an order.
This means the problem is NOT getting customers - it's keeping them.

### 3. Total Revenue: KES 10,760,263.66
This is the headline number from 5,000 orders.

## Skills Used
- JOINs across 3-4 tables
- GROUP BY + SUM + ORDER BY
- CTEs (WITH)
- Window Function RANK() OVER (PARTITION BY...)
- LEFT JOIN + IS NULL to find missing customers
- EXTRACT(MONTH FROM date) for time analysis

## Files
- `queries.sql` - All 8 SQL queries used for this analysis
