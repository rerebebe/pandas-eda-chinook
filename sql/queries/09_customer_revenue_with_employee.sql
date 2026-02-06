-- DESCRIBE Customer;
-- DESCRIBE Employee; 
-- DESCRIBE Invoice;


SELECT
  c.CustomerId AS CustomerId,
  CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
  e.EmployeeId AS EmployeeId,
  CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
  SUM(i.Total) AS TotalSales
FROM Customer c
JOIN Employee e ON c.SupportRepId = e.EmployeeId
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId
ORDER BY TotalSales DESC;


-- List all unique SupportRepId values from the Customer table

-- SELECT DISTINCT SupportRepId FROM Customer WHERE SupportRepId IS NOT NULL;
