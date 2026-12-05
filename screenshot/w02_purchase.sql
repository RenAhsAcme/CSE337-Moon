USE TPCH;
START TRANSACTION;
INSERT INTO Customer (custkey, NAME, nationkey, phone, acctbal)
VALUES
(902, '实验顾客', 11, '020-0100902', 600.00);
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate)
VALUES
(902, 902, 'O', 220.00, '2026-11-20');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax)
VALUES
(902, 101, 201, 1, 2, 220.00, 0, 0);
SELECT
  c.custkey,
  c.NAME AS customer_name,
  o.orderkey,
  l.linenumber,
  p.NAME AS part_name,
  l.suppkey,
  l.quantity,
  l.extendedprice
FROM
  Customer AS c
  JOIN Orders AS o ON o.custkey = c.custkey
  JOIN Lineitem AS l ON l.orderkey = o.orderkey
  JOIN Part AS p ON p.partkey = l.partkey
WHERE
  c.custkey = 902;
ROLLBACK;