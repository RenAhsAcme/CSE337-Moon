USE TPCH;
SELECT
  n.NAME AS nation_name,
  COUNT(s.suppkey) AS supplier_count
FROM
  Nation AS n
  LEFT JOIN Supplier AS s ON s.nationkey = n.nationkey
GROUP BY
  n.nationkey,
  n.NAME
ORDER BY
  n.nationkey;