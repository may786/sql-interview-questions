PRAGMA foreign_keys=ON;
CREATE TABLE departments(id INTEGER PRIMARY KEY,name TEXT UNIQUE NOT NULL);
CREATE TABLE employees(id INTEGER PRIMARY KEY,name TEXT NOT NULL,department_id INTEGER NOT NULL REFERENCES departments(id),salary INTEGER NOT NULL CHECK(salary>=0),manager_id INTEGER REFERENCES employees(id));
CREATE TABLE customers(id INTEGER PRIMARY KEY,name TEXT NOT NULL,city TEXT NOT NULL);
CREATE TABLE products(id INTEGER PRIMARY KEY,name TEXT NOT NULL,price INTEGER NOT NULL CHECK(price>=0));
CREATE TABLE orders(id INTEGER PRIMARY KEY,customer_id INTEGER NOT NULL REFERENCES customers(id),ordered_on TEXT NOT NULL,status TEXT NOT NULL CHECK(status IN ('paid','cancelled','pending')),total INTEGER NOT NULL CHECK(total>=0));
CREATE TABLE order_items(order_id INTEGER NOT NULL REFERENCES orders(id),product_id INTEGER NOT NULL REFERENCES products(id),qty INTEGER NOT NULL CHECK(qty>0),unit_price INTEGER NOT NULL,PRIMARY KEY(order_id,product_id));
CREATE INDEX idx_orders_customer ON orders(customer_id,status);
CREATE INDEX idx_order_date ON orders(ordered_on);
