-- 01: Employees earning at least 70,000, ordered by salary then name
SELECT name,salary FROM employees WHERE salary>=70000 ORDER BY salary DESC,name;
-- 02: Employees with department names
SELECT e.name,d.name FROM employees e JOIN departments d ON d.id=e.department_id ORDER BY e.name;
-- 03: Employee counts including empty departments
SELECT d.name,COUNT(e.id) FROM departments d LEFT JOIN employees e ON e.department_id=d.id GROUP BY d.id,d.name ORDER BY d.id;
-- 04: Departments having at least two employees
SELECT d.name,COUNT(*) FROM departments d JOIN employees e ON e.department_id=d.id GROUP BY d.id,d.name HAVING COUNT(*)>=2 ORDER BY d.name;
-- 05: Second-highest distinct salary
SELECT MAX(salary) FROM employees WHERE salary<(SELECT MAX(salary) FROM employees);
-- 06: Employees and manager names, including top-level staff
SELECT e.name,m.name FROM employees e LEFT JOIN employees m ON e.manager_id=m.id ORDER BY e.id;
-- 07: Customers who have never placed any order
SELECT c.name FROM customers c WHERE NOT EXISTS(SELECT 1 FROM orders o WHERE o.customer_id=c.id) ORDER BY c.name;
-- 08: Paid order revenue per customer, including zeros
SELECT c.name,COALESCE(SUM(o.total),0) FROM customers c LEFT JOIN orders o ON o.customer_id=c.id AND o.status='paid' GROUP BY c.id,c.name ORDER BY c.id;
-- 09: Monthly paid revenue
SELECT substr(ordered_on,1,7) month,SUM(total) FROM orders WHERE status='paid' GROUP BY month ORDER BY month;
-- 10: Paid units sold per product including zeros
SELECT p.name,COALESCE(SUM(CASE WHEN o.status='paid' THEN i.qty ELSE 0 END),0) FROM products p LEFT JOIN order_items i ON i.product_id=p.id LEFT JOIN orders o ON o.id=i.order_id GROUP BY p.id,p.name ORDER BY p.id;
-- 11: Highest salary within each department, including ties
SELECT name,department_id,salary FROM employees e WHERE salary=(SELECT MAX(salary) FROM employees WHERE department_id=e.department_id) ORDER BY department_id,name;
-- 12: Employees above their department average
SELECT e.name FROM employees e WHERE e.salary>(SELECT AVG(salary) FROM employees WHERE department_id=e.department_id) ORDER BY e.name;
-- 13: Running total of paid order revenue by date
SELECT id,SUM(total) OVER(ORDER BY ordered_on,id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM orders WHERE status='paid' ORDER BY ordered_on,id;
-- 14: Dense salary rank (tie-preserving)
SELECT name,DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank FROM employees ORDER BY salary_rank,name;
-- 15: Most recent paid order per customer using a window function
WITH ranked AS (SELECT customer_id,id,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY ordered_on DESC,id DESC) rn FROM orders WHERE status='paid') SELECT customer_id,id FROM ranked WHERE rn=1 ORDER BY customer_id;
-- 16: Customers with two or more paid orders
SELECT c.name,COUNT(*) FROM customers c JOIN orders o ON o.customer_id=c.id WHERE o.status='paid' GROUP BY c.id,c.name HAVING COUNT(*)>=2 ORDER BY c.id;
-- 17: Status counts by conditional aggregation
SELECT SUM(CASE WHEN status='paid' THEN 1 ELSE 0 END),SUM(CASE WHEN status='pending' THEN 1 ELSE 0 END),SUM(CASE WHEN status='cancelled' THEN 1 ELSE 0 END) FROM orders;
-- 18: Find mismatches between order total and line-item subtotal
SELECT o.id FROM orders o LEFT JOIN order_items i ON i.order_id=o.id GROUP BY o.id,o.total HAVING o.total<>COALESCE(SUM(i.qty*i.unit_price),0) ORDER BY o.id;
-- 19: Products not sold in a paid order
SELECT p.name FROM products p WHERE NOT EXISTS(SELECT 1 FROM order_items i JOIN orders o ON o.id=i.order_id WHERE i.product_id=p.id AND o.status='paid') ORDER BY p.name;
-- 20: Management hierarchy from top-level employees
WITH RECURSIVE hierarchy(id,name,level) AS (SELECT id,name,0 FROM employees WHERE manager_id IS NULL UNION ALL SELECT e.id,e.name,h.level+1 FROM employees e JOIN hierarchy h ON e.manager_id=h.id) SELECT name,level FROM hierarchy ORDER BY level,name;
