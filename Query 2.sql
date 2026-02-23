SELECT al.Title AS AlbumTitle, ar.Name AS ArtistName
FROM albums al
JOIN artists ar ON ar.ArtistId = al.ArtistId
WHERE al.Title IS NOT NULL
  AND ar.Name IS NOT NULL;