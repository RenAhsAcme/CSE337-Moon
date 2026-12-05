USE TPCH;
INSERT INTO Region (regionkey, NAME)
VALUES
(1, 'DUPLICATE REGION');
INSERT INTO Nation (nationkey, NAME, regionkey)
VALUES
(901, 'ORPHAN NATION', 9999);
START TRANSACTION;
INSERT INTO Region (regionkey, NAME)
VALUES
(901, 'REFERENCE TEST');
INSERT INTO Nation (nationkey, NAME, regionkey)
VALUES
(901, 'CHILD NATION', 901);
DELETE
FROM
  Region
WHERE
  regionkey = 901;
ROLLBACK;
INSERT INTO Part (partkey, NAME, retailprice)
VALUES
(901, '价格约束样例', 0.00);
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost)
VALUES
(102, 202, - 1, 60.00);