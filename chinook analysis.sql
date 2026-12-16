-- Lists artists with more than 10 track lines sold, along with their track count and total unit-price value.
SELECT   ar.Name AS ArtistName,
         COUNT(*) AS NumberOfTracks,
         SUM(il.UnitPrice) AS Price
FROM     InvoiceLine AS il
         INNER JOIN
         Track AS t
         ON il.TrackId = t.TrackId
         INNER JOIN
         Album AS ab
         ON ab.AlbumId = t.AlbumId
         INNER JOIN
         Artist AS ar
         ON ar.ArtistId = ab.ArtistId
GROUP BY ar.Name
HAVING   COUNT(*) > 10
ORDER BY NumberOfTracks DESC;