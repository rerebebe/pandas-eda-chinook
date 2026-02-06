-- DESCRIBE Invoice;

-- SELECT * FROM Invoice;




SELECT
  Invoice.CustomerId as customer_id,
  Customer.FirstName as first_name,
  Customer.LastName as last_name,
  Customer.City as city,
  Customer.State as state_name,
  Customer.Country as country,
  Customer.Email as email_address,
  YEAR(Invoice.InvoiceDate) AS purchase_year,
  ROUND(SUM(Invoice.TOTAL), 2) as total_revenue
FROM
  Invoice
LEFT JOIN
  Customer ON Invoice.CustomerId = Customer.CustomerId
-- WHERE   
--   YEAR(Invoice.InvoiceDate) = 2021
GROUP BY
  customer_id,
  purchase_year
  
ORDER BY
  purchase_year ASC,
  total_revenue DESC;