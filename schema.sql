PRAGMA foreign_keys = ON;

CREATE TABLE customers (
  id    INTEGER PRIMARY KEY,
  name  TEXT NOT NULL,
  city  TEXT NOT NULL
);

CREATE TABLE products (
  id     INTEGER PRIMARY KEY,
  name   TEXT NOT NULL UNIQUE,
  price  INTEGER NOT NULL CHECK (price > 0),   -- rupees
  stock  INTEGER NOT NULL CHECK (stock >= 0)   -- units on hand now
);

CREATE TABLE orders (
  id           INTEGER PRIMARY KEY,
  customer_id  INTEGER NOT NULL REFERENCES customers(id),
  ordered_on   TEXT NOT NULL
);

CREATE TABLE order_items (
  order_id    INTEGER NOT NULL REFERENCES orders(id),
  product_id  INTEGER NOT NULL REFERENCES products(id),
  quantity    INTEGER NOT NULL CHECK (quantity > 0),
  unit_price  INTEGER NOT NULL CHECK (unit_price > 0),  -- price at time of sale
  PRIMARY KEY (order_id, product_id)
);
