SELECT
  Invoice.CustomerId as customer_id,
  Customer.FirstName as first_name,
  Customer.LastName as last_name,
  Customer.City as city,
  Customer.State as state_name,
  Customer.Country as country,
  Customer.Email as email_address,
  
  ROUND(SUM(Invoice.TOTAL), 2) as total_revenue
FROM
  Invoice
LEFT JOIN
  Customer ON Invoice.CustomerId = Customer.CustomerId
GROUP BY
  customer_id
  
ORDER BY
  total_revenue DESC;





-- SELECT COUNT(*) AS row_count

-- FROM (

-- SELECT
--   Invoice.CustomerId as customer_id,
--   ROUND(SUM(Invoice.TOTAL), 2) as total_revenue
-- FROM
--   Invoice
-- RIGHT JOIN
--   Customer ON Invoice.CustomerId = Customer.CustomerId
-- GROUP BY
--   customer_id
  
-- ) AS sub;