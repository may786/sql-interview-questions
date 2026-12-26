INSERT INTO departments VALUES (1,'Engineering'),(2,'Sales'),(3,'HR'),(4,'Operations');
INSERT INTO employees VALUES (1,'Alice',1,90000,NULL),(2,'Bilal',1,70000,1),(3,'Cara',2,80000,NULL),(4,'Danish',2,60000,3),(5,'Ema',3,50000,NULL),(6,'Farah',1,70000,1);
INSERT INTO customers VALUES (1,'Acme','Dubai'),(2,'Boreal','Dubai'),(3,'Cedar','Abu Dhabi'),(4,'Delta','Sharjah');
INSERT INTO products VALUES (1,'Monitor',10000),(2,'Cable',5000),(3,'Dock',12000),(4,'Stand',4000);
INSERT INTO orders VALUES (1,1,'2026-01-10','paid',10000),(2,1,'2026-02-10','paid',20000),(3,2,'2026-02-12','paid',15000),(4,3,'2026-02-20','cancelled',30000),(5,2,'2026-03-02','paid',5000),(6,3,'2026-03-05','paid',12000),(7,2,'2026-03-08','pending',5000);
INSERT INTO order_items VALUES (1,1,1,10000),(2,1,2,10000),(3,2,3,5000),(4,1,3,10000),(5,2,1,5000),(6,3,1,12000),(7,2,1,5000);
