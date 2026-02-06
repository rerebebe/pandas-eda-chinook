-- DESCRIBE Artist; -- ArtistId
-- DESCRIBE Album; -- ArtistId, AlbumId
-- DESCRIBE Track; -- AlbumId, TrackId
-- DESCRIBE InvoiceLine; -- TrackId

SELECT
    ar.ArtistId AS ArtistId,
    ar.Name AS ArtistName,
    CONCAT(t.Name,  '-  ', t.TrackId) AS TrackName,
    SUM(il.Quantity * il.UnitPrice) AS TotalSold
FROM Artist ar
JOIN Album a ON ar.ArtistId = a.ArtistId
JOIN Track t ON a.AlbumId = t.AlbumId
JOIN InvoiceLine il ON t.TrackId = il.TrackId
GROUP BY t.TrackId, ar.Name, t.Name
ORDER BY TotalSold DESC;


-- SELECT * FROM Track WHERE Name = 'Branch Closing';


-- -- this needs to ask if the song with dierent TrackIds are the same or different songs in styles or genres
-- SELECT 
--     * 
-- FROM Track 
-- WHERE 
--     Name IN (
--         SELECT 
--             Name 
--         FROM Track 
--         GROUP BY 
--             Name 
--         HAVING COUNT(*) > 1
--     )
-- ORDER BY Name;