
CREATE TABLE customers (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL
);
CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  unit_price REAL NOT NULL
);
CREATE TABLE orders (
  id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  order_date TEXT NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE TABLE order_items (
  order_id INTEGER NOT NULL,
  product_id INTEGER NOT NULL,
  quantity INTEGER NOT NULL,
  unit_price REAL NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers VALUES (1,'Alice'),(2,'Bob'),(3,'Carol');
INSERT INTO products VALUES
  (1,'Phone','Electronics',800),
  (2,'Case','Electronics',20),
  (3,'Desk','Furniture',300),
  (4,'Chair','Furniture',150);
INSERT INTO orders VALUES
  (1,1,'2024-12-15'),
  (2,2,'2025-01-10'),
  (3,1,'2025-02-20'),
  (4,3,'2025-03-01');
INSERT INTO order_items VALUES
  (1,1,1,800),(1,2,2,20),
  (2,3,1,300),(2,4,2,150),
  (3,1,1,800),(4,2,1,20);
