-- Made-up sample data.
INSERT INTO customers (id, name, city) VALUES
  (1, 'Customer A', 'Mumbai'),
  (2, 'Customer B', 'Pune'),
  (3, 'Customer C', 'Mumbai'),
  (4, 'Customer D', 'Nashik');

INSERT INTO products (id, name, price, stock) VALUES
  (1, 'Keyboard', 700, 25),
  (2, 'Mouse', 400, 40),
  (3, 'Headset', 1500, 4),
  (4, 'Monitor', 8500, 3),
  (5, 'Webcam', 2000, 10);

INSERT INTO orders (id, customer_id, ordered_on) VALUES
  (1, 1, '2026-10-05'),
  (2, 2, '2026-10-18'),
  (3, 1, '2026-11-02'),
  (4, 3, '2026-11-21'),
  (5, 2, '2026-12-09');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
  (1, 1, 2, 700), (1, 2, 2, 400),
  (2, 4, 1, 8500),
  (3, 3, 1, 1500),
  (4, 2, 5, 400), (4, 1, 1, 700),
  (5, 4, 1, 8500), (5, 3, 2, 1500);
