SELECT
  BillingCountry as country,
  ROUND(SUM(TOTAL), 2) as total_revenue
FROM
  Invoice
GROUP BY
  COUNTRY
ORDER BY
  BillingCountry DESC;



-- see where the customers are located
-- SELECT DISTINCT BillingCountry as country
-- FROM Invoice;