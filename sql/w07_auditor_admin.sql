CREATE ROLE 'auditor' @'localhost';
CREATE USER 'audit_user' @'localhost' IDENTIFIED BY RANDOM PASSWORD;
GRANT SELECT ON
  TPCH.* TO 'auditor' @'localhost';
GRANT 'auditor' @'localhost' TO 'audit_user' @'localhost';
SET DEFAULT ROLE 'auditor' @'localhost' TO 'audit_user' @'localhost';
SHOW GRANTS FOR 'audit_user' @'localhost' USING 'auditor' @'localhost';