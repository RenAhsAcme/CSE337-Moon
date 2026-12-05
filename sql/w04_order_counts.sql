USE TPCH;
SELECT
  c.NAME AS customer_name,
  counts.order_count
FROM
  Customer AS c
  JOIN (SELECT custkey, COUNT(*) AS order_count FROM Orders GROUP BY custkey HAVING COUNT(*) > 1) AS counts ON counts.custkey = c.custkey
ORDER BY
  counts.order_count DESC,
  c.custkey;