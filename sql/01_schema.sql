CREATE DATABASE TPCH CHARACTER
SET utf8mb4;
USE TPCH;
CREATE TABLE Region (regionkey INT, NAME CHAR(25) NOT NULL, COMMENT VARCHAR (152), CONSTRAINT PK_Region PRIMARY KEY (regionkey));
CREATE TABLE Nation (
  nationkey INT,
  NAME CHAR(25) NOT NULL,
  regionkey INT NOT NULL,
  COMMENT VARCHAR (152),
  CONSTRAINT PK_Nation PRIMARY KEY (nationkey),
  CONSTRAINT FK_Nation_Region FOREIGN KEY (regionkey) REFERENCES Region (regionkey)
);
CREATE TABLE Supplier (
  suppkey INT,
  NAME CHAR(25) NOT NULL,
  address VARCHAR (40),
  nationkey INT NOT NULL,
  phone CHAR(15),
  acctbal DECIMAL (10, 2),
  COMMENT VARCHAR (101),
  CONSTRAINT PK_Supplier PRIMARY KEY (suppkey),
  CONSTRAINT FK_Supplier_Nation FOREIGN KEY (nationkey) REFERENCES Nation (nationkey)
);
CREATE TABLE Part (
  partkey INT,
  NAME VARCHAR (55) NOT NULL,
  mfgr CHAR(25),
  brand CHAR(10),
  type VARCHAR (25),
  size INT,
  container CHAR(10),
  retailprice DECIMAL (10, 2) NOT NULL,
  COMMENT VARCHAR (23),
  CONSTRAINT PK_Part PRIMARY KEY (partkey),
  CONSTRAINT CK_Part_Price CHECK (retailprice > 0)
);
CREATE TABLE PartSupp (
  partkey INT,
  suppkey INT,
  availqty INT NOT NULL,
  supplycost DECIMAL (10, 2) NOT NULL,
  COMMENT VARCHAR (199),
  CONSTRAINT PK_PartSupp PRIMARY KEY (partkey, suppkey),
  CONSTRAINT FK_PartSupp_Part FOREIGN KEY (partkey) REFERENCES Part (partkey),
  CONSTRAINT FK_PartSupp_Supplier FOREIGN KEY (suppkey) REFERENCES Supplier (suppkey),
  CONSTRAINT CK_PartSupp_AvailQty CHECK (availqty >= 0)
);
CREATE TABLE Customer (
  custkey INT,
  NAME VARCHAR (25) NOT NULL,
  address VARCHAR (40),
  nationkey INT NOT NULL,
  phone CHAR(15),
  acctbal DECIMAL (10, 2) NOT NULL,
  mktsegment CHAR(10),
  COMMENT VARCHAR (117),
  CONSTRAINT PK_Customer PRIMARY KEY (custkey),
  CONSTRAINT FK_Customer_Nation FOREIGN KEY (nationkey) REFERENCES Nation (nationkey)
);
CREATE TABLE Orders (
  orderkey INT,
  custkey INT NOT NULL,
  orderstatus CHAR(1),
  totalprice DECIMAL (10, 2),
  orderdate DATE,
  orderpriority CHAR(15),
  clerk CHAR(15),
  shippriority INT,
  COMMENT VARCHAR (79),
  CONSTRAINT PK_Orders PRIMARY KEY (orderkey),
  CONSTRAINT FK_Orders_Customer FOREIGN KEY (custkey) REFERENCES Customer (custkey)
);
CREATE TABLE Lineitem (
  orderkey INT,
  partkey INT NOT NULL,
  suppkey INT NOT NULL,
  linenumber INT,
  quantity DECIMAL (10, 2),
  extendedprice DECIMAL (10, 2),
  discount DECIMAL (10, 2),
  tax DECIMAL (10, 2),
  returnflag CHAR(1),
  linestatus CHAR(1),
  shipdate DATE,
  commitdate DATE,
  receiptdate DATE,
  shipinstruct CHAR(25),
  shipmode CHAR(10),
  COMMENT VARCHAR (44),
  CONSTRAINT PK_Lineitem PRIMARY KEY (orderkey, linenumber),
  CONSTRAINT FK_Lineitem_Orders FOREIGN KEY (orderkey) REFERENCES Orders (orderkey),
  CONSTRAINT FK_Lineitem_PartSupp FOREIGN KEY (partkey, suppkey) REFERENCES PartSupp (partkey, suppkey)
);