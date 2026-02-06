-- DESCRIBE Customer;
-- DESCRIBE INVOICE;
-- DESCRIBE InvoiceLine;

-- DESCRIBE Genre;
-- DESCRIBE Track;



-- Find the customers who have purchased tracks from the widest variety of genres.

SELECT
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Country,
    Count(DISTINCT g.NAME) AS GenreCount
FROM
    Genre g
JOIN Track t ON g.GenreId = t.GenreId
JOIN InvoiceLine il ON t.TrackId = il.TrackId
JOIN Invoice i ON il.InvoiceId = i.InvoiceId
JOIN Customer c ON i.CustomerId = c.CustomerId
GROUP BY
    c.CustomerId, c.FirstName, c.LastName, c.Country
ORDER BY
    GenreCount DESC;


-- Alternative solution:

-- SELECT
--     c.CustomerId,
--     c.FirstName,
--     c.LastName,
--     c.Country,
--     COUNT(DISTINCT g.GenreId) AS GenreCount

-- FROM
--     Customer c
-- JOIN Invoice i ON c.CustomerId = i.CustomerId
-- JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
-- JOIN Track t ON il.TrackId = t.TrackId
-- JOIN Genre g ON t.GenreId = g.GenreId
-- GROUP BY
--     c.CustomerId, c.FirstName, c.LastName, c.Country
-- ORDER BY
--     GenreCount DESC;



