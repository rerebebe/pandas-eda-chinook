-- DESCRIBE Employee; 
-- DESCRIBE Customer;
-- DESCRIBE Invoice;

-- only employeeId 3,4,5 have sales
SELECT 
    e.EmployeeId AS EmployeeID,
    e.FirstName AS FirstName,
    e.LastName AS LastName,
    SUM(i.Total)  AS TotalSales
FROM Employee e
LEFT JOIN Customer c ON e.EmployeeId = c.SupportRepId
LEFT JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY e.EmployeeId
ORDER BY TotalSales DESC;


