# Global Superstore — Data Modeling & Analysis

A complete data modeling and analysis project for Global Super Store, built as part of the **Meta Database Engineer Professional Certificate** on [Coursera](https://www.coursera.org/professional-certificates/meta-database-engineer).

## Overview

This project demonstrates how to design and implement a relational database model and dimensional data model for a global retail store, followed by data analysis and visualization using Tableau.

## Tech Stack

- MySQL 8.0
- MySQL Workbench
- Tableau Desktop

## Setup

1. Make sure MySQL is running locally.
2. Open `ERD+STAR_SQL_SCRIPT.sql` in MySQL Workbench and run it to create both the normalized database and the star schema.
3. Open `GlobalSuperstore.twbx` in Tableau Desktop to view the analysis dashboards.

## Database Schema

| Table | Description |
|-------|-------------|
| `customers` | Customer details including name and segment |
| `location` | Geographic data — city, state, country, market, region |
| `products` | Product catalog with category and subcategory |
| `orders` | Order records linked to customers |
| `orderdetails` | Line-item sales data — quantity, sales, profit, discount |

## Star Schema

| Table | Type | Description |
|-------|------|-------------|
| `sales` | Fact | Central fact table — sales, quantity, discount, profit, shipping cost |
| `customer` | Dimension | Customer name and segment |
| `product` | Dimension | Product name, category, subcategory |
| `location` | Dimension | City, state, country, market, region |
| `dates` | Dimension | Year, quarter, month, day |

## Steps

| Step | Description |
|------|-------------|
| 1 | Design database model — ER diagram with normalized schema |
| 2 | Set up MySQL Workbench environment and implement the database |
| 3 | Design dimensional data model — star schema |
| 4 | Tableau map chart — sales by US state |
| 5 | Tableau bubble chart — profits, quantity and shipping cost by US state |
| 6 | Tableau line chart — sales trend over 4 years for states with sales > $40,000 |
| 7 | Interactive dashboard combining all 3 charts with state-level filtering |

## Attribution

Meta Database Engineer Professional Certificate — Meta × Coursera  
Course: [Advanced Data Modeling](https://www.coursera.org/learn/advanced-data-modeling)
