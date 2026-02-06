-- DESCRIBE Artist; -- ArtistId
-- DESCRIBE Album; -- ArtistId, AlbumId
-- DESCRIBE Track; -- AlbumId, TrackId
-- DESCRIBE InvoiceLine; -- TrackId


SELECT Artist.Name AS artist_name, SUM(InvoiceLine.Quantity * InvoiceLine.UnitPrice) AS total_revenue 
FROM
  Artist
JOIN
  Album ON Artist.ArtistId = Album.ArtistId
JOIN
  Track ON Album.AlbumId = Track.AlbumId
JOIN
  InvoiceLine ON Track.TrackId = InvoiceLine.TrackId
GROUP BY Artist.ArtistId, artist_name
ORDER BY total_revenue DESC
