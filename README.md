# Store Database

![banner](banner.svg)

![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge)

A small SQL database for a computer accessories store, written for SQLite. All data is made up.

## Tables
| Table | Holds |
|---|---|
| `customers` | Name and city |
| `products` | Price in rupees and stock on hand |
| `orders` | Who ordered and when |
| `order_items` | Products, quantity and sale price for each order |

## Run it
```
sqlite3 store.db < schema.sql
sqlite3 store.db < data.sql
sqlite3 -header -column store.db < queries.sql
```

## Sample output
Running `queries.sql` on the sample data gives, for example:

```
Monthly sales
month    revenue
-------  -------
2026-10  10700
2026-11  4200
2026-12  11500

Best-selling products by units
name      units_sold  revenue
--------  ----------  -------
Mouse     7           2800
Headset   3           4500
Keyboard  3           2100
Monitor   2           17000

Products running low
name     stock
-------  -----
Monitor  3
Headset  4
```

## Queries
1. Total value of each order
2. Best-selling products
3. Monthly sales
4. Customers by total spent
5. Low stock products

## What it shows
Joins across four tables, `GROUP BY` with aggregates, a `LEFT JOIN` that keeps customers with no orders, date formatting with `strftime`, and `COALESCE` to handle missing values.
