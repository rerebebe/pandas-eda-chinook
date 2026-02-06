-- DESCRIBE Invoice;

-- SELECT * FROM Invoice;


SELECT
  YEAR(Invoice.InvoiceDate) AS revenue_year,
  ROUND(SUM(Invoice.TOTAL), 2) as total_revenue
FROM
  Invoice
GROUP BY
  revenue_year