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

## Queries
1. Total value of each order
2. Best-selling products
3. Monthly sales
4. Customers by total spent
5. Low stock products
