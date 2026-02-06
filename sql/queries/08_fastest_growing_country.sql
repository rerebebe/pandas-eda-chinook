SELECT
  BillingCountry as country,
  YEAR(InvoiceDate) AS Year, 
  MONTH(InvoiceDate) AS Month,
  ROUND(SUM(TOTAL), 2) as total_revenue
FROM
  Invoice
GROUP BY
  Year, Month, COUNTRY
ORDER BY
  BillingCountry DESC;
