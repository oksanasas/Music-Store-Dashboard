-- monthly sales dynamics
SELECT strftime('%Y-%m', InvoiceDate) AS Month
	, COUNT(*) AS Orders
	, COUNT(DISTINCT date(InvoiceDate)) AS DaysWithOrders
	, MAX(date(InvoiceDate)) AS LastDate
FROM Invoice
GROUP BY Month
ORDER BY Month;

-- checking for blank values
SELECT COUNT(*) AS TotalRows
	, COUNT(*) - COUNT(CustomerId) AS MissingCustomer
	, COUNT(*) - COUNT(InvoiceDate) AS MissingDate
	, COUNT(*) - COUNT(BillingCountry) AS MissingCountry
	, COUNT(*) - COUNT(Total) AS MissingTotal
FROM Invoice;

SELECT COUNT(*) AS BlankCountry
FROM Invoice
WHERE TRIM(BillingCountry) = '';

SELECT COUNT(*) AS TotalRows
	, COUNT(*) - COUNT(AlbumId) AS MissingAlbums
	, COUNT(*) - COUNT(GenreId) AS MissingGenres
FROM Track;

SELECT COUNT(*) AS TotalRows
	, COUNT(*) - COUNT(Title) AS MissingTitles
FROM Album;

SELECT COUNT(*) AS EmptyTitles
FROM Album
WHERE TRIM(Title) = '';

SELECT COUNT(*) AS TotalRows
	, COUNT(*) - COUNT(Name) AS MissingNames
FROM Genre;

SELECT COUNT(*) AS EmptyNames
FROM Genre
WHERE TRIM(Name) = '';

-- checking for duplicates
SELECT CustomerId
	, InvoiceDate
	, Total
	, COUNT(*) AS Copies
	, GROUP_CONCAT(InvoiceId) AS InvoiceIds
FROM Invoice
GROUP BY CustomerId, InvoiceDate, Total
HAVING COUNT(*) > 1;

-- comparing Invoice.Total to sum of units
SELECT i.InvoiceId
	, i.Total
	, ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS LinesTotal
FROM Invoice i
LEFT JOIN InvoiceLine il ON il.InvoiceId = i.InvoiceId
GROUP BY i.InvoiceId, i.Total
HAVING ABS(i.Total - COALESCE(SUM(il.UnitPrice * il.Quantity), 0)) > 0.001;

-- checking prices for anomalies
SELECT MIN(UnitPrice)
FROM InvoiceLine;

SELECT MAX(Total)
FROM Invoice;

-- checking whether the same countries are spelled differently (USA і United States)
SELECT DISTINCT BillingCountry 
FROM Invoice;

-- unsold tracks
SELECT COUNT(*) AS NotSoldQuantity
	, CAST(COUNT(*) AS FLOAT) / (SELECT COUNT(*) FROM Track) AS NotSoldPart
FROM Track t
WHERE NOT EXISTS (
	SELECT 1 FROM InvoiceLine il WHERE il.TrackId = t.TrackId
);

-- checking whether we have clients with different billing countries
SELECT CustomerId
FROM Invoice
GROUP BY CustomerId
HAVING COUNT(DISTINCT BillingCountry) > 1;

-- genres distribution in catalog
SELECT g.Name
	, COUNT(t.TrackId) AS TrackCount
	, ROUND(100.0 * COUNT(t.TrackId) / (SELECT COUNT(*) FROM Track), 2) AS CatalogPct
FROM Track t 
JOIN Genre g ON t.GenreId = g.GenreId 
GROUP BY g.GenreId, g.Name
ORDER BY TrackCount DESC
