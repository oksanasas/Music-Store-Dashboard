-- monthly KPI
SELECT date(InvoiceDate, 'start of month') AS Month
	, ROUND(SUM(Total), 2) AS Revenue
	, COUNT(*) AS Orders
	, COUNT(DISTINCT CustomerId) AS Customers
	, ROUND(AVG(Total), 2) AS AvgCheck
FROM Invoice
GROUP BY 1
ORDER BY 1;

-- all transactions
SELECT i.InvoiceId
	, i.InvoiceDate
	, i.CustomerId
	, i.BillingCountry
	, il.TrackId 
	, il.UnitPrice
	, il.Quantity
	, il.InvoiceLineId
	, ROUND(il.UnitPrice * il.Quantity, 2) AS LineRevenue
	, t.Name AS TrackTitle
	, art.Name AS Artist
	, a.Title AS AlbumTitle
	, g.Name AS Genre
FROM Invoice i
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN Track t ON il.TrackId = t.TrackId
JOIN Album a ON t.AlbumId = a.AlbumId
JOIN Artist art ON a.ArtistId = art.ArtistId 
JOIN Genre g ON t.GenreId = g.GenreId;

-- clients and their orders
SELECT CustomerId
	, COUNT(*) AS Orders
	, ROUND(SUM(Total), 2) AS Revenue
	, date(MIN(InvoiceDate)) AS FirstOrder
	, date(MAX(InvoiceDate)) AS LastOrder
	, CAST(julianday((SELECT MAX(InvoiceDate) FROM Invoice))
		- julianday(MAX(InvoiceDate)) AS INTEGER) AS DaysSinceLast
	, MAX(BillingCountry) AS BillingCountry
FROM Invoice
GROUP BY CustomerId;

-- unsold tracks
SELECT t.TrackId
	, g.Name AS Genre
	, CASE
		WHEN EXISTS (SELECT 1 FROM InvoiceLine il WHERE il.TrackId = t.TrackId) THEN 0
		ELSE 1
	END AS IsUnsold
FROM Track t
LEFT JOIN Genre g ON g.GenreId = t.GenreId;
