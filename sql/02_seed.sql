USE TPCH;
START TRANSACTION;
INSERT INTO Region (regionkey, NAME)
VALUES
(1, 'ASIA'),
(2, 'EUROPE'),
(3, 'AMERICA');
INSERT INTO Nation (nationkey, NAME, regionkey)
VALUES
(11, 'CHINA', 1),
(12, 'JAPAN', 1),
(21, 'GERMANY', 2),
(22, 'FRANCE', 2),
(31, 'USA', 3);
INSERT INTO Supplier (suppkey, NAME, address, nationkey, phone, acctbal)
VALUES
(201, '华为', '深圳', 11, '0755-0100201', 2200.00),
(202, '海星电子', '广州', 11, '020-0100202', 1800.00),
(203, 'SONY', '东京', 12, '03-0100203', 2500.00),
(204, '莱茵科技', '柏林', 21, '030-0100204', 1400.00),
(205, '波士顿元件', '波士顿', 31, '617-0100205', 1200.00);
INSERT INTO Part (partkey, NAME, mfgr, brand, type, size, container, retailprice)
VALUES
(101, '光模块', '深圳工厂', 'Opti', 'OPTICAL', 10, 'BOX', 110.00),
(102, '路由板', '深圳工厂', 'Route', 'BOARD', 20, 'BOX', 180.00),
(103, '电源模块', '东京工厂', 'Volt', 'POWER', 15, 'BOX', 75.00),
(104, '千兆网卡', '柏林工厂', 'Rhein', 'NETWORK', 12, 'BOX', 95.00);
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost)
VALUES
(101, 201, 600, 80.00),
(101, 202, 8, 85.00),
(102, 201, 50, 120.00),
(103, 203, 15, 60.00),
(104, 204, 120, 70.00);
INSERT INTO Customer (custkey, NAME, address, nationkey, phone, acctbal, mktsegment)
VALUES
(301, '林青', '广州', 11, '020-0100301', 1200.00, 'BUILDING'),
(302, '周宁', '深圳', 11, '0755-0100302', 500.00, 'HOUSEHOLD'),
(303, '佐藤遥', '东京', 12, '03-0100303', 800.00, 'MACHINERY'),
(304, 'Anna Weber', '柏林', 21, '030-0100304', 900.00, 'AUTOMOBILE'),
(305, 'Alex Chen', '波士顿', 31, '617-0100305', 300.00, 'FURNITURE');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority)
VALUES
(401, 301, 'F', 220.00, '2026-11-03', '2-HIGH'),
(402, 301, 'F', 180.00, '2026-11-05', '3-MEDIUM'),
(403, 302, 'F', 110.00, '2026-11-07', '3-MEDIUM'),
(404, 303, 'F', 225.00, '2026-11-11', '4-NOT SPECIFIED'),
(405, 304, 'F', 95.00, '2026-11-13', '2-HIGH');
INSERT INTO Lineitem (
  orderkey,
  partkey,
  suppkey,
  linenumber,
  quantity,
  extendedprice,
  discount,
  tax,
  returnflag,
  linestatus,
  shipdate,
  commitdate,
  receiptdate,
  shipinstruct,
  shipmode
)
VALUES
(
  401,
  101,
  201,
  1,
  2,
  220.00,
  0,
  0,
  'N',
  'F',
  '2026-11-04',
  '2026-11-05',
  '2026-11-06',
  'NONE',
  'TRUCK'
),
(
  402,
  102,
  201,
  1,
  1,
  180.00,
  0,
  0,
  'N',
  'F',
  '2026-11-06',
  '2026-11-07',
  '2026-11-08',
  'NONE',
  'TRUCK'
),
(
  403,
  101,
  202,
  1,
  1,
  110.00,
  0,
  0,
  'N',
  'F',
  '2026-11-08',
  '2026-11-09',
  '2026-11-10',
  'NONE',
  'MAIL'
),
(
  404,
  103,
  203,
  1,
  3,
  225.00,
  0,
  0,
  'N',
  'F',
  '2026-11-12',
  '2026-11-13',
  '2026-11-14',
  'NONE',
  'RAIL'
),
(
  405,
  104,
  204,
  1,
  1,
  95.00,
  0,
  0,
  'N',
  'F',
  '2026-11-14',
  '2026-11-15',
  '2026-11-16',
  'NONE',
  'MAIL'
);
COMMIT;
SELECT
  *
FROM
  PartSupp
ORDER BY
  partkey,
  suppkey;
SELECT
  custkey,
  orderkey
FROM
  Orders
WHERE
  custkey = 301
ORDER BY
  orderkey;
SELECT
  p.partkey,
  s.NAME AS supplier,
  ps.availqty
FROM
  PartSupp AS ps
  JOIN Part AS p ON p.partkey = ps.partkey
  JOIN Supplier AS s ON s.suppkey = ps.suppkey
ORDER BY
  p.partkey,
  ps.suppkey;