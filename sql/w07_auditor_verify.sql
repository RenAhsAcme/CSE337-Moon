SELECT
  CURRENT_USER() AS authenticated_account,
  CURRENT_ROLE () AS active_role;
SELECT
  custkey,
  NAME
FROM
  TPCH.Customer
ORDER BY
  custkey
  LIMIT 3;
UPDATE TPCH.Customer
SET acctbal = acctbal + 1
WHERE
  custkey = 301
  AND 1 = 0;