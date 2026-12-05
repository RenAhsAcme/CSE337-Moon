USE TPCH;
SELECT
  c.NAME AS customer_name,
  n.NAME AS nation_name,
  c.acctbal
FROM
  Customer AS c
  JOIN Nation AS n ON n.nationkey = c.nationkey
WHERE
  c.acctbal > (SELECT AVG(peer.acctbal) FROM Customer AS peer WHERE peer.nationkey = c.nationkey)
ORDER BY
  c.custkey;
SELECT
  c.custkey,
  c.NAME AS customer_name
FROM
  Customer AS c
WHERE
  NOT EXISTS (SELECT 1 FROM Orders AS o WHERE o.custkey = c.custkey)
ORDER BY
  c.custkey;