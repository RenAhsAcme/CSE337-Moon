USE TPCH;
SELECT
  n.NAME AS nation_name,
  COUNT(DISTINCT s.suppkey) AS supplier_count,
  COUNT(DISTINCT ps.partkey) AS part_type_count,
  SUM(ps.availqty) AS total_available_qty,
  AVG(ps.supplycost) AS avg_supply_cost
FROM
  Nation AS n
  JOIN Supplier AS s ON s.nationkey = n.nationkey
  JOIN PartSupp AS ps ON ps.suppkey = s.suppkey
GROUP BY
  n.nationkey,
  n.NAME
HAVING
  SUM(ps.availqty) > 500
ORDER BY
  total_available_qty DESC,
  n.nationkey;