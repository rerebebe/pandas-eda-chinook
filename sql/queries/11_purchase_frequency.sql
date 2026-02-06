SELECT YEAR(InvoiceDate) AS Year, MONTH(InvoiceDate) AS Month, SUM(Total) AS Revenue
FROM Invoice
GROUP BY Year, Month
ORDER BY Year, Month;

-- No. orders / No. unique customers = Purchase Frequency

-- total: 2240 rows
-- SELECT *
-- FROM Invoice
-- JOIN InvoiceLine ON Invoice.InvoiceId = InvoiceLine.InvoiceId;


SELECT 
    YEAR(InvoiceDate) AS Year,  
    MONTH(InvoiceDate) AS Month,
    COUNT(DISTINCT CustomerId) AS CustomerCount,
    COUNT(InvoiceLine.InvoiceId) AS NumberOfOrders,
    ROUND(COUNT(InvoiceLine.InvoiceId) / COUNT(DISTINCT CustomerId), 2) AS PurchaseCount
FROM Invoice
JOIN InvoiceLine 
    ON Invoice.InvoiceId = InvoiceLine.InvoiceId
GROUP BY 
    YEAR(InvoiceDate), 
    MONTH(InvoiceDate);