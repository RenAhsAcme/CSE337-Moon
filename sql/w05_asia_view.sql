USE TPCH;
CREATE VIEW V_Asia_Customers AS SELECT
  c.*
FROM
  Customer AS c
  JOIN Nation AS n ON n.nationkey = c.nationkey
  JOIN Region AS r ON r.regionkey = n.regionkey
WHERE
  r.NAME = 'ASIA';
SHOW CREATE VIEW V_Asia_Customers;
SELECT
  *
FROM
  V_Asia_Customers
ORDER BY
  custkey;