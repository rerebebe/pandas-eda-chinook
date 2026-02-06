-- find which table has the column 'XXX' (field name)
SELECT TABLE_NAME, COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME = 'UnitPrice'
  AND TABLE_SCHEMA = 'Chinook';




-- how to find the relationship among tables and join them :

-- 1. find the filed name you want to use
-- 2. use the above query to find out which table has that field name
-- 3. put these table name in the order
-- 4. start joining table one by one