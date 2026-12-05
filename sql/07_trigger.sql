USE TPCH;
CREATE TABLE StockAlert_Log (
  alert_id INT AUTO_INCREMENT,
  partkey INT NOT NULL,
  suppkey INT NOT NULL,
  alert_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT PK_StockAlert_Log PRIMARY KEY (alert_id)
);
CREATE TRIGGER trg_partsupp_lowstock AFTER UPDATE ON PartSupp FOR EACH ROW
  INSERT INTO StockAlert_Log (partkey, suppkey) SELECT
    NEW.partkey,
    NEW.suppkey
  WHERE
    NEW.availqty < 10
    AND OLD.availqty >= 10;
  UPDATE PartSupp
  SET availqty = 5
  WHERE
    partkey = 102
    AND suppkey = 201
    AND availqty = 50;
  SELECT
    (SELECT availqty FROM PartSupp WHERE partkey = 102 AND suppkey = 201) AS availqty,
    COUNT(*) AS alerts_after_a
  FROM
    StockAlert_Log;
  SELECT
    *
  FROM
    StockAlert_Log
  ORDER BY
    alert_id;
  UPDATE PartSupp
  SET availqty = 12
  WHERE
    partkey = 103
    AND suppkey = 203
    AND availqty = 15;
  SELECT
    *
  FROM
    StockAlert_Log
  ORDER BY
    alert_id;