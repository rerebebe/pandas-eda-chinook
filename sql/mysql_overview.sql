SHOW TABLES;
DESCRIBE Customer;
DESCRIBE Artist;
DESCRIBE Employee;
DESCRIBE Invoice; -- every transaction record
DESCRIBE InvoiceLine; -- every item in a transaction
DESCRIBE MediaType; -- what kind of media exist in this database
DESCRIBE PlaylistTrack;
DESCRIBE Track;

SELECT COUNT(*) FROM InvoiceLine;
SELECT COUNT(*) FROM Invoice;
SELECT COUNT(*) FROM Track;


SELECT * FROM Track;
SELECT * FROM Artist LIMIT 40;
SELECT * FROM Track LIMIT 40;
SELECT * FROM Invoice LIMIT 40;
SELECT * FROM InvoiceLine;
-- SELECT * FROM Customer LIMIT 40;

SELECT DISTINCT Title FROM Employee;


