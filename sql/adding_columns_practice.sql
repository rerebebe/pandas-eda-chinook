-- alter table and update

-- ALTER TABLE Invoice ADD SalesChannel VARCHAR(20);
-- UPDATE Invoice 
-- SET SalesChannel = CASE 
--     WHEN BillingCountry = 'USA' THEN 'In-Store'
--     ELSE 'Online'
-- END;

-- ALTER TABLE Invoice DROP COLUMN SalesChannel;




-- adding temp column (參考用)
SELECT 
    i.InvoiceId,
    i.BillingCountry,
    i.Total,
    CASE 
        WHEN i.BillingCountry = 'USA' THEN 'In-Store'
        ELSE 'Online'
    END AS SalesChannel
FROM Invoice i;

SELECT * FROM Invoice;

