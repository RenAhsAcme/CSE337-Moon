USE TPCH;
CREATE TEMPORARY TABLE wk8_entity_check (sample_id INT, label VARCHAR (30) NOT NULL, CONSTRAINT PK_wk8_entity_check PRIMARY KEY (sample_id));
INSERT INTO wk8_entity_check (sample_id, label)
VALUES
(1, '有效记录');
SELECT
  *
FROM
  wk8_entity_check;
INSERT INTO wk8_entity_check (sample_id, label)
VALUES
(1, '主键重复');
INSERT INTO wk8_entity_check (sample_id, label)
VALUES
(NULL, '主键为空');
SELECT
  *
FROM
  wk8_entity_check;